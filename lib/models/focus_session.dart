// 专注 / 休息 会话记录
class FocusSession {
  final int? id;
  final String startTime;   // ISO 时间串
  final String endTime;
  final int durationMin;   // 分钟
  final String type;        // work / break
  final String? note;

  const FocusSession({
    this.id, required this.startTime, required this.endTime,
    required this.durationMin, required this.type, this.note,
  });

  Map<String, dynamic> toMap({bool withId = true}) {
    final m = <String, dynamic>{
      'start_time': startTime, 'end_time': endTime,
      'duration_min': durationMin, 'type': type, 'note': note,
    };
    if (withId && id != null) m['id'] = id;
    return m;
  }

  factory FocusSession.fromMap(Map<String, dynamic> m) => FocusSession(
    id: m['id'] as int?,
    startTime: m['start_time'] as String,
    endTime: m['end_time'] as String,
    durationMin: m['duration_min'] as int,
    type: m['type'] as String,
    note: m['note'] as String?,
  );
}
