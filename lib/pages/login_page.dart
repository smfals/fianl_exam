// 登录页：欢迎引导 + 登录 / 注册双模式 + 密码校验
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../services/login_service.dart';

class LoginPage extends StatefulWidget {
  static const routeName = '/login';
  const LoginPage({super.key});

  @override State<LoginPage> createState() => _State();
}

class _State extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _nickCtrl = TextEditingController();
  final _pwdCtrl = TextEditingController();
  final _pwd2Ctrl = TextEditingController();
  final _emailCtrl = TextEditingController();

  bool _loading = false;
  int _step = 0;    // 0→欢迎；1→鉴权
  int _mode = 0;    // 0→登录；1→注册
  bool _obscure = true;
  bool _obscure2 = true;

  @override
  void dispose() {
    _nickCtrl.dispose();
    _pwdCtrl.dispose();
    _pwd2Ctrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _enterShell(UserProfile u) async {
    if (!mounted) return;
    context.read<AppState>().setUser(u);
    Navigator.pushReplacementNamed(context, '/shell');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_step == 0) {
      // ---- 欢迎页 ----
      return Scaffold(
        backgroundColor: theme.colorScheme.surface,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              children: [
                const Spacer(),
                Container(
                  width: 108, height: 108,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.auto_awesome_rounded, size: 56, color: theme.colorScheme.primary),
                ),
                const SizedBox(height: 28),
                Text('心流', style: TextStyle(fontSize: 36, fontWeight: FontWeight.w800, color: theme.colorScheme.primary)),
                const SizedBox(height: 4),
                Text('FocusFlow', style: TextStyle(fontSize: 14, color: Colors.grey.shade500, letterSpacing: 6)),
                const SizedBox(height: 24),
                Text('专注计时 · 习惯打卡 · 心情记录',
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade700), textAlign: TextAlign.center),
                const Spacer(),
                FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(double.infinity, 52),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  ),
                  onPressed: () => setState(() => _step = 1),
                  child: const Text('登录 / 注册', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () async {
                    final anon = '访客${DateTime.now().millisecondsSinceEpoch % 1000}';
                    final u = await LoginService.instance.login(nickname: anon);
                    await _enterShell(u);
                  },
                  child: Text('稍后再说，先逛逛', style: TextStyle(color: Colors.grey.shade600)),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      );
    }

    // ---- 鉴权页（登录 / 注册）----
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => setState(() => _step = 0),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(_mode == 0 ? '欢迎回来' : '欢迎加入',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: theme.colorScheme.primary)),
                const SizedBox(height: 6),
                Text(_mode == 0 ? '登录账号继续你的专注之旅' : '创建一个账号，数据更安全',
                  style: TextStyle(color: Colors.grey.shade500)),
                const SizedBox(height: 20),

                // 模式切换
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(children: [
                    Expanded(child: _modeTab(0, '登录')),
                    Expanded(child: _modeTab(1, '注册')),
                  ]),
                ),
                const SizedBox(height: 24),

                // 昵称
                TextFormField(
                  controller: _nickCtrl,
                  decoration: const InputDecoration(
                    labelText: '昵称 *',
                    hintText: '例如：小明',
                    prefixIcon: Icon(Icons.person_outline_rounded),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return '请输入昵称';
                    if (v.trim().length > 12) return '昵称不超过 12 字';
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                // 密码
                TextFormField(
                  controller: _pwdCtrl,
                  obscureText: _obscure,
                  decoration: InputDecoration(
                    labelText: '密码 *',
                    hintText: '至少 6 位',
                    prefixIcon: const Icon(Icons.lock_outline_rounded),
                    suffixIcon: IconButton(
                      icon: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                      onPressed: () => setState(() => _obscure = !_obscure),
                    ),
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty) return '请输入密码';
                    if (v.length < 6) return '密码至少 6 位';
                    return null;
                  },
                ),
                if (_mode == 1) ...[
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _pwd2Ctrl,
                    obscureText: _obscure2,
                    decoration: InputDecoration(
                      labelText: '确认密码 *',
                      prefixIcon: const Icon(Icons.lock_outline_rounded),
                      suffixIcon: IconButton(
                        icon: Icon(_obscure2 ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                        onPressed: () => setState(() => _obscure2 = !_obscure2),
                      ),
                    ),
                    validator: (v) {
                      if (v == null || v.isEmpty) return '请再次输入密码';
                      if (v != _pwdCtrl.text) return '两次输入的密码不一致';
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _emailCtrl,
                    decoration: const InputDecoration(
                      labelText: '邮箱（可选）',
                      hintText: '用于导出数据时标记身份',
                      prefixIcon: Icon(Icons.mail_outline_rounded),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return null;
                      final re = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
                      if (!re.hasMatch(v.trim())) return '邮箱格式不正确';
                      return null;
                    },
                  ),
                ],
                const SizedBox(height: 28),

                FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(double.infinity, 52),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  ),
                  onPressed: _loading ? null : _submit,
                  child: _loading
                      ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.white))
                      : Text(_mode == 0 ? '登录' : '注册并登录', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(_mode == 0 ? '还没有账号？' : '已有账号？',
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                    GestureDetector(
                      onTap: () {
                        _formKey.currentState?.reset();
                        setState(() => _mode = _mode == 0 ? 1 : 0);
                      },
                      child: Text(_mode == 0 ? '去注册' : '去登录',
                        style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w600, fontSize: 13)),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  '所有数据保存在本地，密码经系统加密存储，不会上传。',
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _modeTab(int idx, String label) {
    final theme = Theme.of(context);
    final active = _mode == idx;
    return GestureDetector(
      onTap: () {
        _formKey.currentState?.reset();
        setState(() => _mode = idx);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: active ? theme.colorScheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Text(label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: active ? Colors.white : Colors.grey.shade700,
            fontWeight: FontWeight.w600,
          )),
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      if (_mode == 0) {
        // 登录
        final err = await LoginService.instance.verifyLogin(
          nickname: _nickCtrl.text, password: _pwdCtrl.text,
        );
        if (err != null) { _toast(err); return; }
        final u = await LoginService.instance.loginRegistered(_nickCtrl.text);
        await _enterShell(u);
      } else {
        // 注册
        final err = await LoginService.instance.register(
          nickname: _nickCtrl.text,
          password: _pwdCtrl.text,
          email: _emailCtrl.text.trim().isEmpty ? null : _emailCtrl.text.trim(),
        );
        if (err != null) { _toast(err); return; }
        final u = await LoginService.instance.loginRegistered(_nickCtrl.text);
        await _enterShell(u);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }
}
