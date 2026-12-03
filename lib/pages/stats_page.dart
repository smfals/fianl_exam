// 统计页：FutureBuilder 三态 + 柱状图 + 环形完成率 + 情绪色块
import 'package:flutter/material.dart';
import '../models/habit.dart';
import '../services/db_service.dart';
import '../widgets/charts.dart';
import '../widgets/state_views.dart';

class StatsPage extends StatefulWidget {
  const StatsPage({super.key});
  @override State<StatsPage> createState() => _State();
}

class _State extends State<StatsPage> {
  late final Future<_StatsData> _future;

  @override void initState() { super.initState(); _future = _load(); }

  Future<_StatsData> _load() async {
    final focus = await DbService.instance.weekFocusMinutes();
    final rate = await DbService.instance.weekCompletionRate();
    final habits = await DbService.instance.listHabits();
    final (done, total) = await DbService.instance.todayHabitProgress();
    int longestStreak = 0;
    for (final h in habits) {
      if (h.longestStreak > longestStreak) longestStreak = h.longestStreak;
    }
    return _StatsData(
      weekFocusMin: focus,
      completionRate: rate,
      longestStreak: longestStreak,
      todayDone: done,
      todayTotal: total,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0,
        title: const Text('数据统计', style: TextStyle(fontWeight: FontWeight.w700))),
      body: FutureBuilder<_StatsData>(
        future: _future,
        builder: (_, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: LoadingDots());
          }
          if (!snap.hasData) return const ErrorView(message: '加载失败');
          final d = snap.data!;
          final labels = ['一', '二', '三', '四', '五', '六', '日'];
          final maxMin = d.weekFocusMin.isEmpty ? 1 : d.weekFocusMin.reduce((a, b) => a > b ? a : b);

          return RefreshIndicator(
            onRefresh: () async { setState(() { _future = _load(); }); await _future; },
            child: ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 40), children: [
              // 柱状图
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: theme.cardColor, borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 14, offset: const Offset(0, 2))]),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Text('本周专注时长', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                    const Spacer(),
                    Text('${maxMin} 分钟', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w700)),
                  ]),
                  const SizedBox(height: 16),
                  BarChart(values: d.weekFocusMin, labels: labels),
                ]),
              ),
              const SizedBox(height: 14),

              Row(children: [
                // 左：环形完成率
                Expanded(child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: theme.cardColor, borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 2))]),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    StatRing(progress: d.completionRate, centerText: '${(d.completionRate * 100).round()}%', color: const Color(0xFF4E9E82)),
                    const SizedBox(height: 6),
                    Text('习惯完成率', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                  ]),
                )),
                const SizedBox(width: 12),
                // 右：连续天数 + 今日
                Expanded(child: Column(children: [
                  Container(
                    height: 106,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: theme.colorScheme.primary.withOpacity(0.10), borderRadius: BorderRadius.circular(20)),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text('${d.longestStreak}', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: theme.colorScheme.primary)),
                      const SizedBox(height: 4),
                      Text('最长连续天数', style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
                    ]),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    height: 106,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: const Color(0xFFE6F3EC), borderRadius: BorderRadius.circular(20)),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text('${d.todayDone}/${d.todayTotal}', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Color(0xFF3E8E72))),
                      const SizedBox(height: 4),
                      Text('今日习惯', style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
                    ]),
                  ),
                ])),
              ]),
              const SizedBox(height: 20),

              // 专注说明
              Padding(padding: const EdgeInsets.all(16),
                child: Text('统计数据来自本地数据库（${d.weekFocusMin.fold<int>(0, (a, b) => a + b)} 分钟 / 本周累计）。',
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500))),
            ]),
          );
        },
      ),
    );
  }
}

class _StatsData {
  final List<int> weekFocusMin;
  final double completionRate;
  final int longestStreak;
  final int todayDone;
  final int todayTotal;
  _StatsData({required this.weekFocusMin, required this.completionRate, required this.longestStreak,
    required this.todayDone, required this.todayTotal});
}
