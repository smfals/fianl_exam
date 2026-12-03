// 习惯模型
class Habit {
  final int? id;
  final String name;
  final String icon;           // 中文单字：水/读/跑...
  final int color;             // ARGB 颜色值
  final int targetPerWeek;     // 每周目标次数
  final int currentStreak;     // 当前连续天数
  final int longestStreak;     // 历史最长
  final String createdAt;      // yyyy-MM-dd

  const Habit({
    this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.targetPerWeek,
    this.currentStreak = 0,
    this.longestStreak = 0,
    required this.createdAt,
  });

  Habit copyWith({
    int? id, String? name, String? icon, int? color,
    int? targetPerWeek, int? currentStreak, int? longestStreak, String? createdAt,
  }) => Habit(
    id: id ?? this.id,
    name: name ?? this.name,
    icon: icon ?? this.icon,
    color: color ?? this.color,
    targetPerWeek: targetPerWeek ?? this.targetPerWeek,
    currentStreak: currentStreak ?? this.currentStreak,
    longestStreak: longestStreak ?? this.longestStreak,
    createdAt: createdAt ?? this.createdAt,
  );

  Map<String, dynamic> toMap({bool withId = true}) {
    final m = <String, dynamic>{
      'name': name, 'icon': icon, 'color': color,
      'target_per_week': targetPerWeek,
      'current_streak': currentStreak, 'longest_streak': longestStreak,
      'created_at': createdAt,
    };
    if (withId && id != null) m['id'] = id;
    return m;
  }

  factory Habit.fromMap(Map<String, dynamic> m) => Habit(
    id: m['id'] as int?,
    name: m['name'] as String,
    icon: m['icon'] as String,
    color: m['color'] as int,
    targetPerWeek: m['target_per_week'] as int,
    currentStreak: m['current_streak'] as int? ?? 0,
    longestStreak: m['longest_streak'] as int? ?? 0,
    createdAt: m['created_at'] as String,
  );
}
