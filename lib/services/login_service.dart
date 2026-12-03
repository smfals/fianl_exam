// 本地登录 —— SharedPreferences 存账号/会话，flutter_secure_storage 加密存密码
import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProfile {
  final String nickname;
  final String? email;
  final int createdAtMillis;

  const UserProfile({required this.nickname, this.email, required this.createdAtMillis});

  Map<String, dynamic> toJson() => {
    'nickname': nickname, 'email': email, 'created_at': createdAtMillis,
  };

  factory UserProfile.fromJson(Map<String, dynamic> j) => UserProfile(
    nickname: j['nickname'] as String,
    email: j['email'] as String?,
    createdAtMillis: j['created_at'] as int,
  );
}

class LoginService {
  static final instance = LoginService._();
  LoginService._();

  SharedPreferences? _sp;
  final _secure = const FlutterSecureStorage();

  static const _kAccounts = 'ff_accounts';   // 已注册账号列表（JSON）
  String _pwdKey(String nick) => 'ff_pwd_$nick';

  Future<void> init() async {
    _sp ??= await SharedPreferences.getInstance();
  }

  SharedPreferences get _prefs => _sp!;

  // ==================== 当前会话 ====================
  bool get hasUser => _prefs.getString('user_nickname') != null;

  UserProfile? get user {
    final n = _prefs.getString('user_nickname');
    if (n == null) return null;
    return UserProfile(
      nickname: n,
      email: _prefs.getString('user_email'),
      createdAtMillis: _prefs.getInt('user_created_at') ?? 0,
    );
  }

  // 游客 / 简单登录：直接建立会话
  Future<UserProfile> login({required String nickname, String? email}) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await _prefs.setString('user_nickname', nickname.trim());
    if (email != null && email.trim().isNotEmpty) {
      await _prefs.setString('user_email', email.trim());
    } else {
      await _prefs.remove('user_email');
    }
    await _prefs.setInt('user_created_at', now);
    return UserProfile(nickname: nickname.trim(), email: email, createdAtMillis: now);
  }

  // 注册账号登录：沿用注册时的创建时间与邮箱
  Future<UserProfile> loginRegistered(String nickname) async {
    final n = nickname.trim();
    final acc = _accounts().firstWhere(
      (a) => a['nickname'] == n,
      orElse: () => <String, dynamic>{},
    );
    final email = acc['email'] as String?;
    final createdAt = (acc['created_at'] as int?) ?? DateTime.now().millisecondsSinceEpoch;
    await _prefs.setString('user_nickname', n);
    if (email != null && email.isNotEmpty) {
      await _prefs.setString('user_email', email);
    } else {
      await _prefs.remove('user_email');
    }
    await _prefs.setInt('user_created_at', createdAt);
    return UserProfile(nickname: n, email: email, createdAtMillis: createdAt);
  }

  Future<void> logout() async {
    await _prefs.remove('user_nickname');
    await _prefs.remove('user_email');
    await _prefs.remove('user_created_at');
  }

  // ==================== 账号注册 / 密码登录 ====================
  List<Map<String, dynamic>> _accounts() {
    final raw = _prefs.getString(_kAccounts);
    if (raw == null) return [];
    try {
      return (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
    } catch (_) {
      return [];
    }
  }

  Future<void> _saveAccounts(List<Map<String, dynamic>> list) async {
    await _prefs.setString(_kAccounts, jsonEncode(list));
  }

  bool accountExists(String nickname) {
    final n = nickname.trim();
    return _accounts().any((a) => a['nickname'] == n);
  }

  // 注册：成功返回 null，失败返回错误提示
  Future<String?> register({
    required String nickname,
    required String password,
    String? email,
  }) async {
    final n = nickname.trim();
    if (n.isEmpty) return '昵称不能为空';
    if (accountExists(n)) return '该昵称已被注册';
    final list = _accounts();
    list.add({
      'nickname': n,
      'email': (email?.trim().isNotEmpty ?? false) ? email!.trim() : null,
      'created_at': DateTime.now().millisecondsSinceEpoch,
    });
    await _saveAccounts(list);
    await _secure.write(key: _pwdKey(n), value: password);
    return null;
  }

  // 校验登录：成功返回 null，失败返回错误提示
  Future<String?> verifyLogin({required String nickname, required String password}) async {
    final n = nickname.trim();
    if (!accountExists(n)) return '账号不存在，请先注册';
    final stored = await _secure.read(key: _pwdKey(n));
    if (stored == null || stored != password) return '密码错误';
    return null;
  }
}
