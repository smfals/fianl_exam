// 三层异常捕获：FlutterError.onError / PlatformDispatcher.onError / runZonedGuarded
import 'dart:async';
import 'dart:collection';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

class ErrorReporter {
  static final instance = ErrorReporter._();
  ErrorReporter._();

  final _entries = Queue<ErrorEntry>();
  static const _max = 20;

  void install() {
    FlutterError.onError = (details) {
      record(details.exception, details.stack ?? StackTrace.empty, source: 'flutter');
    };
    PlatformDispatcher.instance.onError = (e, s) {
      record(e, s, source: 'platform');
      return true;
    };
  }

  void record(Object error, StackTrace stack, {String? source}) {
    _entries.addFirst(ErrorEntry(
      time: DateTime.now(),
      error: error.toString(),
      stack: stack.toString(),
      source: source,
    ));
    while (_entries.length > _max) _entries.removeLast();
    debugPrint('[ErrorReporter] ${source ?? ''}: $error');
  }

  List<ErrorEntry> get errors => List.unmodifiable(_entries);

  Future<R> guard<R>(Future<R> Function() fn) async {
    try {
      return await fn();
    } catch (e, s) {
      record(e, s);
      rethrow;
    }
  }
}

class ErrorEntry {
  final DateTime time;
  final String error;
  final String stack;
  final String? source;
  const ErrorEntry({required this.time, required this.error, required this.stack, this.source});
}

