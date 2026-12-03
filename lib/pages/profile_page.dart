// 我的页：主题 / 专注时长 / 私密口令 / 导出 / 异常记录
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../services/db_service.dart';
import '../services/error_reporter.dart';
import '../services/file_service.dart';
import '../services/login_service.dart';
import '../services/prefs_service.dart';
import '../services/secure_service.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override State<ProfilePage> createState() => _State();
}

class _State extends State<ProfilePage> {
  int _workMin = 25;
  int _breakMin = 5;
  bool _hasPin = false;

  @override void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    await PrefsService.instance.init();
    setState(() {
      _workMin = PrefsService.instance.workMinutes;
      _breakMin = PrefsService.instance.breakMinutes;
    });
    _hasPin = await SecureService.instance.hasPin();
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final app = context.watch<AppState>();
    final user = app.user;

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0,
        title: const Text('我的', style: TextStyle(fontWeight: FontWeight.w700))),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 40), children: [
        // 用户卡
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(color: theme.colorScheme.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(22)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Container(width: 56, height: 56, decoration: BoxDecoration(color: theme.colorScheme.primary, shape: BoxShape.circle),
                child: Icon(Icons.person, color: theme.colorScheme.surface, size: 28)),
              const SizedBox(width: 14),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(user?.nickname ?? '未登录', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text('心流 FocusFlow  v1.0.0  ·  启动 ${app.launchCount} 次', style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
              ])),
            ]),
          ]),
        ),
        const SizedBox(height: 12),

        // 深色模式
        _tileSwitch(context, '深色模式', app.dark, app.toggleTheme),

        // 工作 / 休息时长
        _tileArrow(context, '工作时长', '$_workMin 分钟', () => _editMinutes('work')),
        _tileArrow(context, '休息时长', '$_breakMin 分钟', () => _editMinutes('break')),

        // 私密口令
        _tileArrow(context, '私密心情口令', _hasPin ? '已设置' : '未设置', () => _managePin()),

        // 分割线
        const SizedBox(height: 4),
        _tileArrow(context, '导出数据 (JSON)', null, () => _export()),
        _tileArrow(context, '异常记录', null, () => _showErrors()),
        _tileArrow(context, '关于', null, () => _showAbout()),
      ]),
    );
  }

  Widget _tileSwitch(BuildContext ctx, String label, bool val, VoidCallback onChanged) {
    final theme = Theme.of(ctx);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(color: theme.cardColor, borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))]),
      child: ListTile(
        title: Text(label, style: const TextStyle(fontSize: 14)),
        trailing: Switch(value: val, onChanged: (_) => onChanged(), activeColor: theme.colorScheme.primary),
      ),
    );
  }

  Widget _tileArrow(BuildContext ctx, String label, String? trailing, VoidCallback onTap) {
    final theme = Theme.of(ctx);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(color: theme.cardColor, borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))]),
      child: ListTile(
        title: Text(label, style: const TextStyle(fontSize: 14)),
        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
          if (trailing != null) Text(trailing, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
          const SizedBox(width: 6),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ]),
        onTap: onTap,
      ),
    );
  }

  Future<void> _editMinutes(String kind) async {
    final controller = TextEditingController(text: '${kind == 'work' ? _workMin : _breakMin}');
    final ok = await showDialog<bool>(context: context, builder: (c) => AlertDialog(
      title: Text(kind == 'work' ? '工作时长（分钟）' : '休息时长（分钟）'),
      content: TextField(controller: controller, keyboardType: TextInputType.number),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('取消')),
        FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('确定')),
      ],
    ));
    if (ok != true) return;
    final v = int.tryParse(controller.text);
    if (v == null || v < 1 || v > 60) return;
    if (kind == 'work') {
      await PrefsService.instance.setWorkMinutes(v);
      setState(() => _workMin = v);
    } else {
      await PrefsService.instance.setBreakMinutes(v);
      setState(() => _breakMin = v);
    }
  }

  Future<void> _managePin() async {
    if (_hasPin) {
      final ok = await showDialog<bool>(context: context, builder: (c) => AlertDialog(
        title: const Text('清除私密口令？'),
        content: const Text('清除后私密心情不再受保护。'),
        actions: [TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('取消')),
          FilledButton(style: FilledButton.styleFrom(backgroundColor: Colors.redAccent), onPressed: () async {
            await SecureService.instance.clearPin();
            if (mounted) { _hasPin = false; setState(() {}); Navigator.pop(c, true); }
          }, child: const Text('清除'))],
      ));
      if (ok == true) _hasPin = false;
      return;
    }
    // 设置新口令
    final ctrl = TextEditingController();
    final ok = await showDialog<bool>(context: context, builder: (c) => AlertDialog(
      title: const Text('设置私密心情口令'),
      content: TextField(controller: ctrl, keyboardType: TextInputType.number, obscureText: true,
        decoration: const InputDecoration(hintText: '4~6 位数字')),
      actions: [TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('取消')),
        FilledButton(onPressed: () {
          final v = ctrl.text.trim();
          if (RegExp(r'^\d{4,6}$').hasMatch(v)) { Navigator.pop(c, true); }
        }, child: const Text('设置'))],
    ));
    if (ok == true) {
      await SecureService.instance.savePin(ctrl.text.trim());
      if (mounted) { _hasPin = true; setState(() {}); }
    }
  }

  Future<void> _export() async {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('正在导出...')));
    try {
      final habits = await DbService.instance.listHabits();
      final sessions = await DbService.instance.listRecentFocus(limit: 999);
      final path = await FileService.instance.exportJson(
        filename: 'focusflow',
        data: {'user': context.read<AppState>().user?.toJson(), 'habits': habits.map((h) => h.toMap()).toList(),
          'focus_sessions': sessions.map((s) => s.toMap()).toList()},
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(path != null ? '已导出到：$path' : '导出失败')));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('导出失败：$e')));
    }
  }

  Future<void> _showErrors() async {
    // 先触发一个模拟异常
    await showModalBottomSheet(context: context, shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (c) {
        final errors = ErrorReporter.instance.errors;
        return SafeArea(child: Column(children: [
          Padding(padding: const EdgeInsets.all(16), child: Row(children: [
            const Text('异常记录', style: TextStyle(fontWeight: FontWeight.w700)),
            const Spacer(),
            TextButton(onPressed: () async {
              Future.delayed(const Duration(milliseconds: 50), () { throw StateError('模拟异常：这是一次主动抛出的测试异常'); });
            }, child: const Text('模拟异常')),
          ])),
          Expanded(child: errors.isEmpty
              ? const Center(child: Text('暂无异常记录 🎉', style: TextStyle(color: Colors.grey)))
              : ListView.builder(itemCount: errors.length, itemBuilder: (_, i) {
                  final e = errors[i];
                  return ListTile(
                    title: Text(e.error, maxLines: 1, overflow: TextOverflow.ellipsis),
                    subtitle: Text('${e.source ?? ''} · ${e.time}', style: const TextStyle(fontSize: 11)),
                    isThreeLine: false,
                  );
                })),
        ]));
      });
  }

  void _showAbout() {
    showAboutDialog(context: context, applicationName: '心流 FocusFlow',
      applicationVersion: '1.0.0',
      applicationIcon: Container(width: 50, height: 50, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary, shape: BoxShape.circle), alignment: Alignment.center, child: const Icon(Icons.auto_awesome_rounded, color: Colors.white)),
      children: [const Text('移动应用软件开发实训（2026秋）期末作业'), const Text('专注计时 · 习惯打卡 · 心情记录'), const SizedBox(height: 6), const Text('数据全本地存储，不上传任何信息。', style: TextStyle(color: Colors.grey))]);
  }
}
