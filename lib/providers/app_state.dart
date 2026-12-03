// 全局状态：主题、用户、刷新信号
import 'package:flutter/foundation.dart';
import '../services/login_service.dart';
import '../services/prefs_service.dart';

class AppState extends ChangeNotifier {
  bool _dark = false;
  UserProfile? _user;
  int _launchCount = 0;
  Function(int)? setTabCallback;   // AppShell 注册，让子页能切 Tab

  bool get dark => _dark;
  UserProfile? get user => _user;
  int get launchCount => _launchCount;

  Future<void> init() async {
    await LoginService.instance.init();
    await PrefsService.instance.init();
    _dark = PrefsService.instance.darkMode;
    _launchCount = await PrefsService.instance.incrementLaunch();
    _user = LoginService.instance.user;
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _dark = !_dark;
    await PrefsService.instance.setDarkMode(_dark);
    notifyListeners();
  }

  void setUser(UserProfile? u) {
    _user = u;
    notifyListeners();
  }

  void refresh() => notifyListeners();
}
