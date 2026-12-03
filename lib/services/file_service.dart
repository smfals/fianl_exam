// 格言缓存 + JSON 导出
import 'dart:convert';
import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../models/quote.dart';

class FileService {
  static final instance = FileService._();
  FileService._();

  Future<String> get documentsPath async {
    final d = await getApplicationDocumentsDirectory();
    return d.path;
  }

  File _quoteCacheFile(String dir) => File(p.join(dir, 'quote_cache.json'));

  Future<Quote?> readQuoteCache() async {
    try {
      final dir = await documentsPath;
      final f = _quoteCacheFile(dir);
      if (!await f.exists()) return null;
      final j = jsonDecode(await f.readAsString()) as Map<String, dynamic>;
      return Quote(text: j['text'] as String, from: j['from'] as String);
    } catch (_) {
      return null;
    }
  }

  Future<void> writeQuoteCache(Quote q) async {
    try {
      final dir = await documentsPath;
      await _quoteCacheFile(dir).writeAsString(jsonEncode(q.toJson()));
    } catch (_) { /* 忽略 */ }
  }

  // 导出所有数据库内容为 JSON（用户页点击触发）
  Future<String?> exportJson({required String filename, required Map<String, dynamic> data}) async {
    try {
      final dir = await documentsPath;
      final ts = DateTime.now().toIso8601String().replaceAll(RegExp(r'[:\.]'), '-');
      final path = p.join(dir, 'focusflow_${filename}_$ts.json');
      await File(path).writeAsString(JsonEncoder.withIndent('  ').convert(data));
      return path;
    } catch (_) {
      return null;
    }
  }
}
