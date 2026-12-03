// 登录页：欢迎引导 + 登录 / 注册双模式 + 密码校验（全量 S.of 国际化）
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../services/login_service.dart';
import '../l10n/generated/app_localizations.dart';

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
    final S = AppLocalizations.of(context)!;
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
                Text(S.appTitle,
                  style: TextStyle(fontSize: 38, fontWeight: FontWeight.w500, letterSpacing: 6, color: theme.colorScheme.primary)),
                const SizedBox(height: 4),
                Text(S.appSubtitle, style: TextStyle(fontSize: 11, color: Colors.grey.shade500, letterSpacing: 4)),
                const SizedBox(height: 24),
                Text(S.appTagline,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade700), textAlign: TextAlign.center),
                const Spacer(),
                FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(double.infinity, 52),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  ),
                  onPressed: () => setState(() => _step = 1),
                  child: Text(S.loginRegister, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () async {
                    final anon = '${S.visitor}${DateTime.now().millisecondsSinceEpoch % 1000}';
                    final u = await LoginService.instance.login(nickname: anon);
                    await _enterShell(u);
                  },
                  child: Text(S.later, style: TextStyle(color: Colors.grey.shade600)),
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
                Text(_mode == 0 ? S.welcomeLoginTitle : S.welcomeRegisterTitle,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: theme.colorScheme.primary)),
                const SizedBox(height: 6),
                Text(_mode == 0 ? S.welcomeLoginSub : S.welcomeRegisterSub,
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
                    Expanded(child: _modeTab(0, S.login)),
                    Expanded(child: _modeTab(1, S.register)),
                  ]),
                ),
                const SizedBox(height: 24),

                // 昵称
                TextFormField(
                  controller: _nickCtrl,
                  decoration: InputDecoration(
                    labelText: S.nickname,
                    hintText: S.nicknameHint,
                    prefixIcon: const Icon(Icons.person_outline_rounded),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return S.nicknameEmpty;
                    if (v.trim().length > 12) return S.nicknameTooLong;
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                // 密码
                TextFormField(
                  controller: _pwdCtrl,
                  obscureText: _obscure,
                  decoration: InputDecoration(
                    labelText: S.password,
                    hintText: S.passwordHint,
                    prefixIcon: const Icon(Icons.lock_outline_rounded),
                    suffixIcon: IconButton(
                      icon: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                      onPressed: () => setState(() => _obscure = !_obscure),
                    ),
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty) return S.passwordEmpty;
                    if (v.length < 6) return S.passwordTooShort;
                    return null;
                  },
                ),
                if (_mode == 1) ...[
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _pwd2Ctrl,
                    obscureText: _obscure2,
                    decoration: InputDecoration(
                      labelText: S.confirmPassword,
                      prefixIcon: const Icon(Icons.lock_outline_rounded),
                      suffixIcon: IconButton(
                        icon: Icon(_obscure2 ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                        onPressed: () => setState(() => _obscure2 = !_obscure2),
                      ),
                    ),
                    validator: (v) {
                      if (v == null || v.isEmpty) return S.confirmPasswordEmpty;
                      if (v != _pwdCtrl.text) return S.passwordNotMatch;
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _emailCtrl,
                    decoration: InputDecoration(
                      labelText: S.emailOptional,
                      hintText: S.emailHint,
                      prefixIcon: const Icon(Icons.mail_outline_rounded),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return null;
                      final re = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
                      if (!re.hasMatch(v.trim())) return S.emailInvalid;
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
                      : Text(_mode == 0 ? S.login : S.registerAndLogin, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(_mode == 0 ? S.noAccountYet : S.hasAccount,
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: () {
                        _formKey.currentState?.reset();
                        setState(() => _mode = _mode == 0 ? 1 : 0);
                      },
                      child: Text(_mode == 0 ? S.goRegister : S.goLogin,
                        style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w600, fontSize: 13)),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  S.allDataLocal,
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
    final S = AppLocalizations.of(context)!;
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      if (_mode == 0) {
        final err = await LoginService.instance.verifyLogin(
          nickname: _nickCtrl.text, password: _pwdCtrl.text,
        );
        if (err != null) { _toast(err); return; }
        final u = await LoginService.instance.loginRegistered(_nickCtrl.text);
        await _enterShell(u);
      } else {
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
