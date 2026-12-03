// flutter_secure_storage：私密心情口令
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureService {
  static final instance = SecureService._();
  SecureService._();
  final _box = const FlutterSecureStorage();

  static const _kPin = 'focusflow_private_pin';

  Future<bool> hasPin() async => (await _box.read(key: _kPin)) != null;

  Future<void> savePin(String pin) async => await _box.write(key: _kPin, value: pin);

  Future<bool> verifyPin(String pin) async {
    final s = await _box.read(key: _kPin);
    return s != null && s == pin;
  }

  Future<void> clearPin() async => await _box.delete(key: _kPin);
}
