// 今日页：问候语 + 格言（先缓存后网络 + 离线回退）+ 专注/习惯数据 + 快捷按钮（全量 S.of 国际化）
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/quote.dart';
import '../providers/app_state.dart';
import '../services/api_service.dart';
import '../services/db_service.dart';
import '../widgets/state_views.dart';
import '../services/login_service.dart';
import '../l10n/generated/app_localizations.dart';
import 'focus_page.dart';
import 'habits_page.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override State<HomePage> createState() => _State();
}

class _State extends State<HomePage> {
  Quote? _quote;
  int _focusMin = 0;
  (int, int) _habitProgress = (0, 0);
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _boot();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final app = context.read<AppState>();
    app.addListener(_onAppChanged);
  }

  @override void dispose() {
    context.read<AppState>().removeListener(_onAppChanged);
    super.dispose();
  }

  void _onAppChanged() => _boot();

  Future<void> _boot() async {
    setState(() => _loading = true);
    final quote = await ApiService.instance.fetchQuote();
    final focusMin = await DbService.instance.todayFocusMinutes();
    final progress = await DbService.instance.todayHabitProgress();
    if (!mounted) return;
    setState(() {
      _quote = quote;
      _focusMin = focusMin;
      _habitProgress = progress;
      _loading = false;
    });
  }

  String _greeting(S) {
    final h = DateTime.now().hour;
    if (h < 6) return S.greetingLateNight;
    if (h < 11) return S.greetingMorning;
    if (h < 14) return S.greetingAfternoon;
    if (h < 18) return S.greetingGoodAfternoon;
    return S.greetingEvening;
  }

  @override
  Widget build(BuildContext context) {
    final S = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final user = context.watch<AppState>().user;
    final name = user?.nickname ?? S.defaultNickname;
    final (done, total) = _habitProgress;
    final pct = total == 0 ? 0.0 : done / total;
    final locale = Localizations.localeOf(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(S.appTitle, style: TextStyle(fontWeight: FontWeight.w700, color: theme.colorScheme.primary)),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: S.logout,
            onPressed: () => _confirmLogout(S),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: LoadingDots())
          : RefreshIndicator(
              onRefresh: _boot,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
                children: [
                  // 问候卡
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withOpacity(0.10),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${_greeting(S)}，$name', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 4),
                        Text(
                          DateFormat.yMMMEd(locale.languageCode).format(DateTime.now()),
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // 格言卡
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 16, offset: const Offset(0, 2))],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(width: 3, height: 54, decoration: BoxDecoration(color: theme.colorScheme.primary, borderRadius: BorderRadius.circular(2))),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('“${_quote?.text ?? ''}”',
                                style: TextStyle(fontSize: 16, color: theme.colorScheme.primary, fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 4),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Text(_quote?.from != null && _quote!.from.isNotEmpty ? '—— ${_quote!.from}' : '',
                                  style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // 双卡（专注 / 习惯）
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: theme.cardColor,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 2))],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(S.todayFocus, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                              const SizedBox(height: 4),
                              Row(children: [
                                Text('$_focusMin', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: theme.colorScheme.primary)),
                                const SizedBox(width: 6),
                                Text(S.minutesUnit, style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                              ]),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: theme.cardColor,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 2))],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(S.todayHabit, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                              const SizedBox(height: 4),
                              Row(children: [
                                Text('$done/$total', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: theme.colorScheme.primary)),
                              ]),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // 进度条
                  Row(
                    children: [
                      Text(S.todayProgress, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                      const Spacer(),
                      Text('${(pct * 100).round()}%', style: TextStyle(fontSize: 12, color: theme.colorScheme.primary, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(7),
                    child: LinearProgressIndicator(
                      value: pct, minHeight: 10,
                      backgroundColor: theme.colorScheme.primary.withOpacity(0.08),
                      valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
                    ),
                  ),
                  const SizedBox(height: 22),

                  // 快捷按钮
                  Row(
                    children: [
                      Expanded(child: _quickBtn(context, Icons.timer_rounded, S.startFocus, theme.colorScheme.primary, () {
                        context.read<AppState>().setTabCallback?.call(1);
                      })),
                      const SizedBox(width: 12),
                      Expanded(child: _quickBtn(context, Icons.list_alt_rounded, S.goHabits, theme.colorScheme.secondary, () {
                        context.read<AppState>().setTabCallback?.call(2);
                      })),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // 小贴士
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(S.tipTitle, style: TextStyle(fontWeight: FontWeight.w700, color: theme.colorScheme.primary)),
                        const SizedBox(height: 4),
                        Text(S.tipBody,
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade700, height: 1.5)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _quickBtn(BuildContext ctx, IconData icon, String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 54,
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14)),
        ]),
      ),
    );
  }

  Future<void> _confirmLogout(S) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(S.logoutTitle),
        content: Text(S.logoutConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(S.cancel)),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: Text(S.logout)),
        ],
      ),
    );
    if (ok != true) return;
    await LoginService.instance.logout();
    if (!mounted) return;
    context.read<AppState>().setUser(null);
    Navigator.pushReplacementNamed(context, LoginPage.routeName);
  }
}
