// 键值配置：主题 / 专注时长 / 启动次数
import 'package:shared_preferences/shared_preferences.dart';

class PrefsService {
  static final instance = PrefsService._();
  PrefsService._();

  SharedPreferences? _sp;

  Future<void> init() async {
    _sp ??= await SharedPreferences.getInstance();
  }

  SharedPreferences get _prefs => _sp!;

  bool get darkMode => _prefs.getBool('dark_mode') ?? false;
  Future<void> setDarkMode(bool v) async => _prefs.setBool('dark_mode', v);

  int get workMinutes => _prefs.getInt('work_minutes') ?? 25;
  Future<void> setWorkMinutes(int v) async => _prefs.setInt('work_minutes', v);

  int get breakMinutes => _prefs.getInt('break_minutes') ?? 5;
  Future<void> setBreakMinutes(int v) async => _prefs.setInt('break_minutes', v);

  int get launchCount => _prefs.getInt('launch_count') ?? 0;
  Future<int> incrementLaunch() async {
    final c = launchCount + 1;
    await _prefs.setInt('launch_count', c);
    return c;
  }

  // 语言：'zh' / 'en' / 'ja'，null 时跟随系统
  String? get localeCode => _prefs.getString('locale_code');
  Future<void> setLocaleCode(String? v) async {
    if (v == null) await _prefs.remove('locale_code');
    else await _prefs.setString('locale_code', v);
  }
}
