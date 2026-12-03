// 心情记录
class MoodEntry {
  final int? id;
  final String date;       // yyyy-MM-dd
  final int mood;          // 1~5 对应 😢😐😊😄😍
  final String? note;
  final int isPrivate;     // 0 / 1
  final String createdAt;

  const MoodEntry({
    this.id, required this.date, required this.mood, this.note,
    this.isPrivate = 0, required this.createdAt,
  });

  MoodEntry copyWith({int? id, String? date, int? mood, String? note, int? isPrivate, String? createdAt}) => MoodEntry(
    id: id ?? this.id, date: date ?? this.date, mood: mood ?? this.mood,
    note: note ?? this.note, isPrivate: isPrivate ?? this.isPrivate,
    createdAt: createdAt ?? this.createdAt,
  );

  static const moodIcons = ['', '😢', '😐', '😊', '😄', '😍'];

  Map<String, dynamic> toMap({bool withId = true}) {
    final m = <String, dynamic>{
      'date': date, 'mood': mood, 'note': note,
      'is_private': isPrivate, 'created_at': createdAt,
    };
    if (withId && id != null) m['id'] = id;
    return m;
  }

  factory MoodEntry.fromMap(Map<String, dynamic> m) => MoodEntry(
    id: m['id'] as int?, date: m['date'] as String, mood: m['mood'] as int,
    note: m['note'] as String?, isPrivate: m['is_private'] as int? ?? 0,
    createdAt: m['created_at'] as String,
  );
}
