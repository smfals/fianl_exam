// SQLite：4 张表 + v1 建表 + 并发防护 + 参数化查询
import 'dart:async';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import '../models/habit.dart';
import '../models/habit_record.dart';
import '../models/focus_session.dart';
import '../models/mood_entry.dart';

class DbService {
  DbService._();
  static final instance = DbService._();

  static Database? _db;
  static bool _opening = false;

  Future<Database> get db async {
    if (_db != null) return _db!;
    if (_opening) {
      // 等待首次打开完成
      await Future.delayed(const Duration(milliseconds: 50));
      return db;
    }
    _opening = true;
    try {
      _db = await _open();
    } finally {
      _opening = false;
    }
    return _db!;
  }

  Future<Database> _open() async {
    final dir = await getDatabasesPath();
    final path = p.join(dir, 'focusflow.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, v) async {
        await db.execute('''
          CREATE TABLE habits (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            icon TEXT NOT NULL,
            color INTEGER NOT NULL,
            target_per_week INTEGER NOT NULL,
            current_streak INTEGER DEFAULT 0,
            longest_streak INTEGER DEFAULT 0,
            created_at TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE habit_records (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            habit_id INTEGER NOT NULL,
            date TEXT NOT NULL,
            completed INTEGER NOT NULL DEFAULT 0,
            UNIQUE(habit_id, date)
          )
        ''');
        await db.execute('''
          CREATE TABLE focus_sessions (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            start_time TEXT NOT NULL,
            end_time TEXT NOT NULL,
            duration_min INTEGER NOT NULL,
            type TEXT NOT NULL,
            note TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE mood_entries (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            date TEXT NOT NULL,
            mood INTEGER NOT NULL,
            note TEXT,
            is_private INTEGER DEFAULT 0,
            created_at TEXT NOT NULL
          )
        ''');
      },
    );
  }

  // ==================== Habit ====================
  Future<List<Habit>> listHabits() async {
    final d = await db;
    final rows = await d.query('habits', orderBy: 'id DESC');
    return rows.map(Habit.fromMap).toList();
  }

  Future<int> insertHabit(Habit h) async {
    final d = await db;
    return await d.insert('habits', h.toMap(withId: false));
  }

  Future<int> updateHabit(Habit h) async {
    final d = await db;
    return await d.update('habits', h.toMap(), where: 'id = ?', whereArgs: [h.id]);
  }

  Future<int> deleteHabit(int id) async {
    final d = await db;
    await d.delete('habit_records', where: 'habit_id = ?', whereArgs: [id]);
    return await d.delete('habits', where: 'id = ?', whereArgs: [id]);
  }

  // ==================== HabitRecord ====================
  Future<void> toggleHabitRecord(int habitId, String date) async {
    final d = await db;
    final existing = await d.query(
      'habit_records', where: 'habit_id = ? AND date = ?', whereArgs: [habitId, date],
    );
    if (existing.isEmpty) {
      await d.insert('habit_records', {
        'habit_id': habitId, 'date': date, 'completed': 1,
      });
    } else {
      final c = existing.first['completed'] as int? ?? 0;
      await d.update(
        'habit_records', {'completed': c == 1 ? 0 : 1},
        where: 'habit_id = ? AND date = ?', whereArgs: [habitId, date],
      );
    }
    await _updateStreak(habitId);
  }

  Future<bool> isCompletedToday(int habitId, String date) async {
    final d = await db;
    final rows = await d.query(
      'habit_records', where: 'habit_id = ? AND date = ? AND completed = 1',
      whereArgs: [habitId, date], limit: 1,
    );
    return rows.isNotEmpty;
  }

  // 连续天数
  Future<void> _updateStreak(int habitId) async {
    final d = await db;
    final h = await d.query('habits', where: 'id = ?', whereArgs: [habitId]);
    if (h.isEmpty) return;

    final rows = await d.query(
      'habit_records', where: 'habit_id = ? AND completed = 1',
      whereArgs: [habitId], orderBy: 'date DESC',
    );
    if (rows.isEmpty) {
      await d.update('habits', {'current_streak': 0}, where: 'id = ?', whereArgs: [habitId]);
      return;
    }

    // 倒序日期 → 连续计数
    final completedDates = rows.map((r) => r['date'] as String).toList();
    int streak = 0;
    final today = DateTime.now();
    var cursor = DateTime(today.year, today.month, today.day);
    while (completedDates.contains(_fmt(cursor))) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    final longest = h.first['longest_streak'] as int? ?? 0;
    await d.update('habits', {
      'current_streak': streak,
      'longest_streak': streak > longest ? streak : longest,
    }, where: 'id = ?', whereArgs: [habitId]);
  }

  // ==================== FocusSession ====================
  Future<int> insertFocusSession(FocusSession s) async {
    final d = await db;
    return await d.insert('focus_sessions', s.toMap(withId: false));
  }

  Future<int> todayFocusMinutes() async {
    final d = await db;
    final today = _fmt(DateTime.now());
    final rows = await d.rawQuery(
      'SELECT COALESCE(SUM(duration_min),0) AS s FROM focus_sessions WHERE type = ? AND date(start_time) = ?',
      ['work', today],
    );
    return (rows.first['s'] as int?) ?? 0;
  }

  // 近 7 天每日专注分钟（返回周一~周日或近 7 天按天）
  Future<List<int>> weekFocusMinutes() async {
    final d = await db;
    final now = DateTime.now();
    final days = List<int>.generate(7, (_) => 0);
    for (var i = 0; i < 7; i++) {
      final date = _fmt(now.subtract(Duration(days: i)));
      final rows = await d.rawQuery(
        'SELECT COALESCE(SUM(duration_min),0) AS s FROM focus_sessions WHERE type = ? AND date(start_time) = ?',
        ['work', date],
      );
      days[6 - i] = (rows.first['s'] as int?) ?? 0;
    }
    return days;
  }

  Future<List<FocusSession>> listRecentFocus({int limit = 20}) async {
    final d = await db;
    final rows = await d.query('focus_sessions', orderBy: 'start_time DESC', limit: limit);
    return rows.map(FocusSession.fromMap).toList();
  }

  // ==================== MoodEntry ====================
  Future<int> insertMood(MoodEntry m) async {
    final d = await db;
    return await d.insert('mood_entries', m.toMap(withId: false));
  }

  Future<List<MoodEntry>> listMoods({bool includePrivate = false}) async {
    final d = await db;
    String where = '1=1';
    List<dynamic> args = [];
    if (!includePrivate) {
      where = 'is_private = 0';
    }
    final rows = await d.query('mood_entries', where: where, whereArgs: args, orderBy: 'date DESC');
    return rows.map(MoodEntry.fromMap).toList();
  }

  // ==================== 统计 ====================
  // 今日习惯完成数 + 总数
  Future<(int, int)> todayHabitProgress() async {
    final d = await db;
    final totalRow = await d.rawQuery('SELECT COUNT(*) AS c FROM habits');
    final total = (totalRow.first['c'] as int?) ?? 0;
    if (total == 0) return (0, 0);
    final today = _fmt(DateTime.now());
    final doneRow = await d.rawQuery(
      'SELECT COUNT(DISTINCT h.id) AS c FROM habits h '
      'JOIN habit_records r ON r.habit_id = h.id AND r.date = ? AND r.completed = 1',
      [today],
    );
    final done = (doneRow.first['c'] as int?) ?? 0;
    return (done, total);
  }

  // 本周完成率（所有周）
  Future<double> weekCompletionRate() async {
    final d = await db;
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    final weekDates = List<String>.generate(7, (i) => _fmt(weekStart.add(Duration(days: i))));
    final habits = await d.query('habits');
    if (habits.isEmpty) return 0.0;
    int total = 0, done = 0;
    for (final h in habits) {
      final hid = h['id'];
      for (final dt in weekDates) {
        total++;
        final rs = await d.query(
          'habit_records',
          where: 'habit_id = ? AND date = ? AND completed = 1',
          whereArgs: [hid, dt],
        );
        if (rs.isNotEmpty) done++;
      }
    }
    return total == 0 ? 0.0 : done / total;
  }

  String _fmt(DateTime d) => d.toIso8601String().substring(0, 10);
}
