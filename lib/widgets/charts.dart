// 柱状图 + 环形完成率 + 情绪色块（全部 CustomPaint）
import 'package:flutter/material.dart';
import 'progress_ring.dart';

class BarChart extends StatelessWidget {
  final List<int> values;      // 长度 7
  final List<String> labels;   // 长度 7
  final Color? color;
  final double height;
  const BarChart({super.key, required this.values, required this.labels, this.color, this.height = 140});

  @override
  Widget build(BuildContext context) {
    final c = color ?? Theme.of(context).colorScheme.primary;
    final maxV = values.isEmpty ? 1 : values.reduce((a, b) => a > b ? a : b);
    return SizedBox(
      height: height + 22,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.0, end: 1.0),
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOutCubic,
        builder: (_, anim, __) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(values.length, (i) {
              final v = values[i];
              final h = maxV == 0 ? 10.0 : (v / maxV) * height * anim;
              final isMax = v == maxV && v > 0;
              return Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      height: h,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: isMax ? c : c.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(labels[i], style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
                  ],
                ),
              );
            }),
          );
        },
      ),
    );
  }
}

class StatRing extends StatelessWidget {
  final double progress;   // 0~1
  final String centerText; // 72%
  final Color? color;
  const StatRing({super.key, required this.progress, required this.centerText, this.color});

  @override
  Widget build(BuildContext context) {
    final c = color ?? Theme.of(context).colorScheme.primary;
    return ProgressRing(
      progress: progress,
      size: 90,
      strokeWidth: 12,
      color: c,
      child: Center(
        child: Text(centerText, style: TextStyle(fontWeight: FontWeight.bold, color: c, fontSize: 15)),
      ),
    );
  }
}

