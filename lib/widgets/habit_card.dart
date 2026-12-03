// 习惯卡片：GestureDetector 支持单击 / 双击 / 长按
import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/habit.dart';

class HabitCard extends StatelessWidget {
  final Habit habit;
  final bool isCompleted;
  final VoidCallback onTap;     // 单击：打卡
  final VoidCallback onDoubleTap; // 双击：编辑
  final VoidCallback onLongPress; // 长按：操作表

  const HabitCard({
    super.key, required this.habit, required this.isCompleted,
    required this.onTap, required this.onDoubleTap, required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,   // 保证整块可点
      onTap: onTap,
      onDoubleTap: onDoubleTap,
      onLongPress: onLongPress,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12, offset: const Offset(0, 2)),
          ],
        ),
        child: Row(
          children: [
            // 图标
            Container(
              width: 52, height: 52,
              decoration: BoxDecoration(
                color: Color(habit.color).withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: Text(habit.icon, style: TextStyle(fontSize: 22, color: Color(habit.color), fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(habit.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(
                    AppLocalizations.of(context)!.habitStreakLine(habit.currentStreak, habit.targetPerWeek),
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                  ),
                ],
              ),
            ),
            // 勾选按钮
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
              child: isCompleted
                  ? Container(
                      key: const ValueKey('done'),
                      width: 44, height: 44,
                      decoration: BoxDecoration(color: const Color(0xFF6FBF9F), shape: BoxShape.circle),
                      child: const Icon(Icons.check, color: Colors.white, size: 24),
                    )
                  : Container(
                      key: const ValueKey('todo'),
                      width: 44, height: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.grey.shade300, width: 1.5),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
