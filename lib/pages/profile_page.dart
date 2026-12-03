// 我的页：主题 / 语言 / 专注时长 / 私密口令 / 导出 / 异常记录
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../services/db_service.dart';
import '../services/error_reporter.dart';
import '../services/file_service.dart';
import '../services/prefs_service.dart';
import '../services/secure_service.dart';
import '../l10n/generated/app_localizations.dart';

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
    final S = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final app = context.watch<AppState>();
    final user = app.user;

    // 当前语言标签
    String currentLangLabel = S.languageFollowSystem;
    if (app.locale == const Locale('zh')) currentLangLabel = S.languageZh;
    if (app.locale == const Locale('en')) currentLangLabel = S.languageEn;
    if (app.locale == const Locale('ja')) currentLangLabel = S.languageJa;

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0,
        title: Text(S.profileTitle, style: const TextStyle(fontWeight: FontWeight.w700))),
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
                Text(user?.nickname ?? S.notLoggedIn, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(S.profileLaunchCount(app.launchCount), style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
              ])),
            ]),
          ]),
        ),
        const SizedBox(height: 12),

        // 深色模式
        _tileSwitch(context, S.darkMode, app.dark, app.toggleTheme),

        // 应用语言
        _tileArrow(context, S.language, currentLangLabel, () => _chooseLanguage(app)),

        // 工作 / 休息时长
        _tileArrow(context, S.workMinutes, S.workMinutesUnit(_workMin), () => _editMinutes('work')),
        _tileArrow(context, S.breakMinutes, S.workMinutesUnit(_breakMin), () => _editMinutes('break')),

        // 私密口令
        _tileArrow(context, S.privatePin, _hasPin ? S.pinSet : S.pinNotSet, () => _managePin()),

        // 分割线
        const SizedBox(height: 4),
        _tileArrow(context, S.exportData, null, () => _export()),
        _tileArrow(context, S.errorLog, null, () => _showErrors()),
        _tileArrow(context, S.about, null, () => _showAbout()),
        const SizedBox(height: 8),
        // 退出登录
        Center(child: TextButton.icon(
          onPressed: () => _confirmLogout(app),
          icon: const Icon(Icons.logout_rounded, size: 18),
          label: Text(S.logout, style: TextStyle(color: theme.colorScheme.error)),
        )),
      ]),
    );
  }

  Future<void> _chooseLanguage(AppState app) async {
    final S = AppLocalizations.of(context)!;
    final options = <_LangOption>[
      _LangOption(null, S.languageFollowSystem, Icons.brightness_auto_rounded),
      _LangOption(const Locale('zh'), S.languageZh, Icons.translate_rounded),
      _LangOption(const Locale('en'), S.languageEn, Icons.translate_rounded),
      _LangOption(const Locale('ja'), S.languageJa, Icons.translate_rounded),
    ];
    await showModalBottomSheet(context: context, builder: (c) {
      return SafeArea(child: Column(mainAxisSize: MainAxisSize.min, children: [
        Padding(padding: const EdgeInsets.fromLTRB(20, 14, 16, 6), child: Text(S.language, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16))),
        ...options.map((o) {
          final selected = (o.locale == null && app.locale == null) ||
              (o.locale != null && app.locale == o.locale);
          return ListTile(
            leading: Icon(o.icon),
            title: Text(o.label),
            trailing: selected ? const Icon(Icons.check_rounded) : null,
            onTap: () async {
              await app.setLocale(o.locale);
              if (c.mounted) Navigator.pop(c);
            },
          );
        }),
      ]));
    });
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
    final S = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: '${kind == 'work' ? _workMin : _breakMin}');
    final ok = await showDialog<bool>(context: context, builder: (c) => AlertDialog(
      title: Text(kind == 'work' ? S.editWorkMinutes : S.editBreakMinutes),
      content: TextField(controller: controller, keyboardType: TextInputType.number),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c, false), child: Text(S.cancel)),
        FilledButton(onPressed: () => Navigator.pop(c, true), child: Text(S.ok)),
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
    final S = AppLocalizations.of(context)!;
    if (_hasPin) {
      final ok = await showDialog<bool>(context: context, builder: (c) => AlertDialog(
        title: Text(S.clearPin),
        content: Text(S.clearPinBody),
        actions: [TextButton(onPressed: () => Navigator.pop(c, false), child: Text(S.cancel)),
          FilledButton(style: FilledButton.styleFrom(backgroundColor: Colors.redAccent), onPressed: () async {
            await SecureService.instance.clearPin();
            if (mounted) { _hasPin = false; setState(() {}); Navigator.pop(c, true); }
          }, child: Text(S.pinClear))],
      ));
      if (ok == true) _hasPin = false;
      return;
    }
    final ctrl = TextEditingController();
    final ok = await showDialog<bool>(context: context, builder: (c) => AlertDialog(
      title: Text(S.setPin),
      content: TextField(controller: ctrl, keyboardType: TextInputType.number, obscureText: true,
        decoration: InputDecoration(hintText: S.pinHint)),
      actions: [TextButton(onPressed: () => Navigator.pop(c, false), child: Text(S.cancel)),
        FilledButton(onPressed: () {
          final v = ctrl.text.trim();
          if (RegExp(r'^\d{4,6}$').hasMatch(v)) { Navigator.pop(c, true); }
        }, child: Text(S.ok))],
    ));
    if (ok == true) {
      await SecureService.instance.savePin(ctrl.text.trim());
      if (mounted) { _hasPin = true; setState(() {}); }
    }
  }

  Future<void> _export() async {
    final S = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(S.exporting)));
    try {
      final habits = await DbService.instance.listHabits();
      final sessions = await DbService.instance.listRecentFocus(limit: 999);
      final path = await FileService.instance.exportJson(
        filename: 'focusflow',
        data: {'habits': habits.map((h) => h.toMap()).toList(),
          'focus_sessions': sessions.map((s) => s.toMap()).toList()},
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(path != null ? S.exportSuccess(path) : S.exportFail)));
    } catch (e) {
      final S = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${S.exportFail}: $e')));
    }
  }

  Future<void> _showErrors() async {
    final S = AppLocalizations.of(context)!;
    await showModalBottomSheet(context: context, shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (c) {
        final errors = ErrorReporter.instance.errors;
        return SafeArea(child: Column(children: [
          Padding(padding: const EdgeInsets.all(16), child: Row(children: [
            Text(S.errorLog, style: const TextStyle(fontWeight: FontWeight.w700)),
            const Spacer(),
            TextButton(onPressed: () async {
              Future.delayed(const Duration(milliseconds: 50), () { throw StateError('simulated'); });
            }, child: Text(S.simulateError)),
          ])),
          Expanded(child: errors.isEmpty
              ? Center(child: Text(S.noError, style: TextStyle(color: Colors.grey.shade500)))
              : ListView.builder(itemCount: errors.length, itemBuilder: (_, i) {
                  final e = errors[i];
                  return ListTile(
                    title: Text(e.error, maxLines: 1, overflow: TextOverflow.ellipsis),
                    subtitle: Text('${e.source ?? ''} · ${e.time}', style: const TextStyle(fontSize: 11)),
                  );
                })),
        ]));
      });
  }

  void _showAbout() {
    showAboutDialog(context: context, applicationName: 'FocusFlow',
      applicationVersion: '1.0.0',
      applicationIcon: Container(width: 50, height: 50, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary, shape: BoxShape.circle), alignment: Alignment.center, child: const Icon(Icons.auto_awesome_rounded, color: Colors.white)),
      children: const [Text('Mobile App Development Training (2026 Fall)'), Text('Pomodoro · Habits · Mood'), SizedBox(height: 6), Text('All data stays local.', style: TextStyle(color: Colors.grey))]);
  }

  Future<void> _confirmLogout(AppState app) async {
    final S = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(context: context, builder: (c) => AlertDialog(
      title: Text(S.logoutTitle),
      content: Text(S.logoutConfirm),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c, false), child: Text(S.cancel)),
        FilledButton(style: FilledButton.styleFrom(backgroundColor: Theme.of(c).colorScheme.error),
          onPressed: () => Navigator.pop(c, true), child: Text(S.logout)),
      ],
    ));
    if (ok != true) return;
    app.setUser(null);
    if (mounted) Navigator.of(context).pushReplacementNamed('/login');
  }
}

class _LangOption {
  final Locale? locale;
  final String label;
  final IconData icon;
  _LangOption(this.locale, this.label, this.icon);
}

