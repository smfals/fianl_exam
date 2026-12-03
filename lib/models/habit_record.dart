// 习惯打卡记录（每天一个）
class HabitRecord {
  final int? id;
  final int habitId;
  final String date;     // yyyy-MM-dd
  final int completed;   // 0 / 1

  const HabitRecord({
    this.id, required this.habitId, required this.date, this.completed = 0,
  });

  HabitRecord copyWith({int? id, int? habitId, String? date, int? completed}) => HabitRecord(
    id: id ?? this.id, habitId: habitId ?? this.habitId,
    date: date ?? this.date, completed: completed ?? this.completed,
  );

  Map<String, dynamic> toMap({bool withId = true}) {
    final m = <String, dynamic>{
      'habit_id': habitId, 'date': date, 'completed': completed,
    };
    if (withId && id != null) m['id'] = id;
    return m;
  }

  factory HabitRecord.fromMap(Map<String, dynamic> m) => HabitRecord(
    id: m['id'] as int?,
    habitId: m['habit_id'] as int,
    date: m['date'] as String,
    completed: m['completed'] as int,
  );
}
