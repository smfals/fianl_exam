// 专注页：StreamBuilder 每秒计时 + ProgressRing + AnimatedSwitcher + 今日记录
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/focus_session.dart';
import '../providers/app_state.dart';
import '../services/db_service.dart';
import '../services/prefs_service.dart';
import '../widgets/progress_ring.dart';
import '../widgets/state_views.dart';

class FocusPage extends StatefulWidget {
  const FocusPage({super.key});
  @override State<FocusPage> createState() => _State();
}

enum _Mode { work, rest }

class _State extends State<FocusPage> {
  Timer? _timer;
  DateTime? _start;
  Duration _remaining = const Duration(minutes: 25);
  Duration _total = const Duration(minutes: 25);
  bool _running = false;
  _Mode _mode = _Mode.work;

  int _completedWorkSessions = 0;
  List<FocusSession> _recent = [];
  bool _loadingRecent = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
    _loadRecent();
  }

  @override void dispose() { _timer?.cancel(); super.dispose(); }

  Future<void> _loadSettings() async {
    await PrefsService.instance.init();
    setState(() {
      _total = Duration(minutes: PrefsService.instance.workMinutes);
      _remaining = _total;
    });
  }

  Future<void> _loadRecent() async {
    final list = await DbService.instance.listRecentFocus(limit: 15);
    if (mounted) setState(() { _recent = list; _loadingRecent = false; });
  }

  void _toggle() {
    if (_running) {
      // 暂停
      _timer?.cancel();
      _running = false;
      setState(() {});
    } else {
      // 开始 / 继续
      _start ??= DateTime.now().subtract(_total - _remaining);
      _running = true;
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        setState(() {
          _remaining -= const Duration(seconds: 1);
          if (_remaining <= Duration.zero) {
            _remaining = Duration.zero;
            _running = false;
            _timer?.cancel();
            _completeSession();
          }
        });
      });
    }
  }

  void _reset() {
    _timer?.cancel();
    setState(() {
      _running = false;
      _start = null;
      _remaining = _total;
    });
  }

  Future<void> _completeSession() async {
    final now = DateTime.now();
    final start = _start ?? now.subtract(_total);
    final minutes = _total.inMinutes;
    await DbService.instance.insertFocusSession(FocusSession(
      startTime: start.toIso8601String(),
      endTime: now.toIso8601String(),
      durationMin: minutes,
      type: _mode.name,
    ));
    if (_mode == _Mode.work) _completedWorkSessions++;
    if (!mounted) return;
    final S = AppLocalizations.of(context)!;
    // SnackBar 提示
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(_mode == _Mode.work
          ? S.focusSnackWork
          : S.focusSnackBreak),
      duration: const Duration(seconds: 2),
    ));
    // 自动切换
    _mode = _mode == _Mode.work ? _Mode.rest : _Mode.work;
    final mins = _mode == _Mode.work
        ? PrefsService.instance.workMinutes
        : PrefsService.instance.breakMinutes;
    _total = Duration(minutes: mins);
    _remaining = _total;
    _start = null;
    _running = false;
    setState(() {});
    await _loadRecent();
    if (!mounted) return;
    context.read<AppState>().refresh();
  }

  @override
  Widget build(BuildContext context) {
    final S = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final pct = _total.inSeconds == 0 ? 0.0 : 1 - _remaining.inSeconds / _total.inSeconds;
    final mm = _remaining.inMinutes.remainder(60).toString().padLeft(2, '0');
    final ss = _remaining.inSeconds.remainder(60).toString().padLeft(2, '0');
    final isWork = _mode == _Mode.work;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        title: Text(S.focusTitle, style: const TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: RefreshIndicator(
        onRefresh: _loadRecent,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
          children: [
            // 模式切换
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _modeChip(isWork, S.focusModeWork, Icons.work_rounded),
                    _modeChip(!isWork, S.focusModeBreak, Icons.coffee_rounded),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),

            // 进度环
            Center(
              child: ProgressRing(
                progress: pct,
                size: 240,
                strokeWidth: 16,
                color: isWork ? theme.colorScheme.primary : Colors.orangeAccent.shade400,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('$mm:$ss', style: TextStyle(fontSize: 48, fontWeight: FontWeight.w800, color: theme.colorScheme.primary)),
                    const SizedBox(height: 6),
                    Text(
                      '${isWork ? S.focusModeWork : S.focusModeBreak} · #${_completedWorkSessions + 1}',
                      style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // 控制按钮
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(110, 54), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: _toggle,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: Row(key: ValueKey(_running), mainAxisSize: MainAxisSize.min, children: [
                      Icon(_running ? Icons.pause : Icons.play_arrow_rounded),
                      const SizedBox(width: 4),
                      Text(_running ? S.focusPause : S.focusStart, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                    ]),
                  ),
                ),
                const SizedBox(width: 16),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(110, 54), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: _reset,
                  child: Text(S.focusReset, style: const TextStyle(fontSize: 15)),
                ),
              ],
            ),
            const SizedBox(height: 28),

            // 今日记录
            Text(S.focusTodayRecord, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            if (_loadingRecent) ...[
              const Center(child: Padding(padding: EdgeInsets.all(32), child: LoadingDots())),
            ] else if (_recent.isEmpty) ...[
              EmptyState(title: S.focusNoRecord, icon: Icons.timer_outlined,
                subtitle: S.focusStartFirst),
            ] else ...[
              ..._recent.map((s) {
                final isW = s.type == 'work';
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: theme.cardColor,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 2))],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(
                          color: (isW ? theme.colorScheme.primary : Colors.orangeAccent).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        alignment: Alignment.center,
                        child: Icon(isW ? Icons.work : Icons.coffee, size: 18, color: isW ? theme.colorScheme.primary : Colors.orangeAccent),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(S.focusSessionLine(s.durationMin, isW ? S.focusModeWork : S.focusModeBreak), style: const TextStyle(fontWeight: FontWeight.w600)),
                            const SizedBox(height: 2),
                            Text('${_timeLabel(s.startTime)}', style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                          ],
                        ),
                      ),
                      Text('✓', style: TextStyle(fontSize: 18, color: const Color(0xFF6FBF9F), fontWeight: FontWeight.w700)),
                    ],
                  ),
                );
              }),
            ],
          ],
        ),
      ),
    );
  }

  Widget _modeChip(bool active, String label, IconData icon) {
    final theme = Theme.of(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: active ? theme.colorScheme.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 16, color: active ? Colors.white : theme.colorScheme.primary),
        const SizedBox(width: 6),
        Text(label, style: TextStyle(color: active ? Colors.white : theme.colorScheme.primary, fontWeight: FontWeight.w600)),
      ]),
    );
  }

  String _timeLabel(String iso) {
    final d = DateTime.tryParse(iso);
    if (d == null) return '';
    return '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
  }
}
