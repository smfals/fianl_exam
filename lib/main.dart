// 入口：runZonedGuarded 三层异常捕获 + 柔和 Material 3 主题 + 路由表
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'providers/app_state.dart';
import 'services/error_reporter.dart';
import 'pages/login_page.dart';
import 'pages/app_shell.dart';
import 'pages/habit_editor_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // 中文日期格式（今日页问候日期）
  try { await initializeDateFormatting('zh_CN', null); } catch (_) {}

  runZonedGuarded(() async {
    // 第二层：FlutterError.onError 已在 ErrorReporter.install 里接管
    ErrorReporter.instance.install();
    try {
      final appState = AppState();
      await appState.init();
      runApp(FocusFlowApp(appState: appState));
    } catch (e, s) {
      ErrorReporter.instance.record(e, s, source: 'main-startup');
      rethrow;
    }
  }, (e, s) {
    // 第三层：runZonedGuarded 捕获所有未被 FluterError 捕获的异常
    ErrorReporter.instance.record(e, s, source: 'zoned');
  });
}

class FocusFlowApp extends StatelessWidget {
  final AppState appState;
  const FocusFlowApp({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: appState,
      child: Consumer<AppState>(
        builder: (_, app, __) {
          final isDark = app.dark;
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: '心流 FocusFlow',
            // ========== 柔和 Material 3 主题 ==========
            theme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF2F7D6D),   // 雾绿主色
                brightness: Brightness.light,
              ),
              scaffoldBackgroundColor: const Color(0xFFFBFAF5),  // 奶油纸底
              cardTheme: CardThemeData(
                elevation: 0, color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              ),
              appBarTheme: const AppBarTheme(centerTitle: false, scrolledUnderElevation: 0),
              dividerTheme: const DividerThemeData(color: Color(0xFFEAEAE2), thickness: 1, space: 20),
              filledButtonTheme: FilledButtonThemeData(
                style: FilledButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  minimumSize: const Size(double.infinity, 52),
                ),
              ),
              inputDecorationTheme: InputDecorationTheme(
                filled: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFF2F7D6D), width: 1.5)),
                errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Colors.redAccent)),
              ),
              pageTransitionsTheme: const PageTransitionsTheme(builders: {TargetPlatform.android: ZoomPageTransitionsBuilder()}),
            ),
            darkTheme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2F7D6D), brightness: Brightness.dark),
              scaffoldBackgroundColor: const Color(0xFF1B1D1C),
              appBarTheme: const AppBarTheme(centerTitle: false, scrolledUnderElevation: 0),
              dividerTheme: const DividerThemeData(color: Color(0xFF353735), thickness: 1, space: 20),
            ),
            themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
            home: _Entry(),
            routes: {
              LoginPage.routeName: (_) => const LoginPage(),
              AppShell.routeName: (_) => const AppShell(),
              HabitEditorPage.routeName: (_) => const HabitEditorPage(),
            },
          );
        },
      ),
    );
  }
}

class _Entry extends StatelessWidget {
  @override Widget build(BuildContext context) {
    final user = context.watch<AppState>().user;
    // 有用户直接进 shell，否则进登录页
    if (user != null) return const AppShell();
    return const LoginPage();
  }
}

