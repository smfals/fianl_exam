// 第11课：网络 —— 一言 + 分类错误
import 'dart:convert';
import 'dart:async';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import '../models/quote.dart';
import 'file_service.dart';

enum ApiErrorType { network, timeout, server, parse }

class ApiException implements Exception {
  final String message;
  final ApiErrorType type;
  const ApiException(this.message, this.type);
  @override String toString() => '[$type] $message';
}

class ApiService {
  static final instance = ApiService._();
  ApiService._();

  // 先缓存后网络，失败回退内置
  Future<Quote> fetchQuote() async {
    // 1) 先展示缓存（不阻塞 UI，由调用方决定显示）
    final cached = await FileService.instance.readQuoteCache();

    try {
      // 2) 请求网络，8s 超时
      final res = await http
          .get(Uri.parse('https://v1.hitokoto.cn/'))
          .timeout(const Duration(seconds: 8));
      if (res.statusCode != 200) {
        throw ApiException('服务器异常 ${res.statusCode}', ApiErrorType.server);
      }
      final j = jsonDecode(utf8.decode(res.bodyBytes));
      final quote = Quote(text: j['hitokoto'] as String? ?? '', from: j['from'] as String? ?? '');
      if (quote.text.isNotEmpty) {
        await FileService.instance.writeQuoteCache(quote);
        return quote;
      }
      throw ApiException('返回为空', ApiErrorType.parse);
    } on SocketException {
      // 3) 网络不可用 → 回退缓存 → 回退内置
      if (cached != null) return cached;
      return await _loadFallback();
    } on TimeoutException {
      if (cached != null) return cached;
      return await _loadFallback();
    } on ApiException {
      if (cached != null) return cached;
      return await _loadFallback();
    } catch (_) {
      return cached ?? await _loadFallback();
    }
  }

  Future<Quote> _loadFallback() async {
    try {
      final raw = await rootBundle.loadString('assets/quotes.json');
      final list = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
      list.shuffle();
      final j = list.first;
      return Quote(text: j['text'] as String, from: j['from'] as String? ?? '');
    } catch (_) {
      return const Quote(text: '今日事，今日毕。', from: '佚名');
    }
  }
}

