//﻿// 入口：runZonedGuarded 三层异常捕获 + 柔和 Material 3 主题 + 路由表 + 多语言
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/generated/app_localizations.dart';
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
            // ========== 多语言 ==========
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('zh'),
              Locale('en'),
              Locale('ja'),
            ],
            locale: app.locale,
            // ========== 柔和 Material 3 主题（霞鹜文楷 + 奶油纸张质感） ==========
            theme: _buildTheme(Brightness.light),
            darkTheme: _buildTheme(Brightness.dark),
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

// 统一主题：霞鹜文楷 + 奶油纸张 + 大圆角 / 轻阴影
ThemeData _buildTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  final scheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF2F7D6D), // 雾绿主色
    brightness: brightness,
  ).copyWith(
    secondary: isDark ? const Color(0xFFC9A87D) : const Color(0xFFA9805A), // 暖砂
    tertiary: isDark ? const Color(0xFF8FA79B) : const Color(0xFF7E9C8C),
    surface: isDark ? const Color(0xFF1D2321) : const Color(0xFFFFFDF8),
  );

  final base = ThemeData(useMaterial3: true, brightness: brightness, colorScheme: scheme);

  TextStyle? tune(TextStyle? s, {
    FontWeight weight = FontWeight.w400,
    double spacing = 0.4,
    double? height,
  }) => s?.copyWith(
        fontFamily: 'LXGWWenKai',
        fontWeight: weight,
        letterSpacing: spacing,
        height: height,
      );

  final text = base.textTheme.copyWith(
    displayLarge: tune(base.textTheme.displayLarge, weight: FontWeight.w500, spacing: 1.2, height: 1.25),
    displayMedium: tune(base.textTheme.displayMedium, weight: FontWeight.w500, spacing: 1.0, height: 1.25),
    displaySmall: tune(base.textTheme.displaySmall, weight: FontWeight.w500, spacing: 0.8),
    headlineLarge: tune(base.textTheme.headlineLarge, weight: FontWeight.w500, spacing: 0.8),
    headlineMedium: tune(base.textTheme.headlineMedium, weight: FontWeight.w500, spacing: 0.6),
    headlineSmall: tune(base.textTheme.headlineSmall, weight: FontWeight.w500, spacing: 0.6),
    titleLarge: tune(base.textTheme.titleLarge, weight: FontWeight.w500, spacing: 0.6),
    titleMedium: tune(base.textTheme.titleMedium, weight: FontWeight.w500, spacing: 0.4),
    bodyLarge: tune(base.textTheme.bodyLarge, spacing: 0.3, height: 1.55),
    bodyMedium: tune(base.textTheme.bodyMedium, spacing: 0.2, height: 1.5),
    bodySmall: tune(base.textTheme.bodySmall, spacing: 0.2, height: 1.45),
    labelLarge: tune(base.textTheme.labelLarge, weight: FontWeight.w500, spacing: 1.2, height: 1.2),
    labelMedium: tune(base.textTheme.labelMedium, spacing: 0.6),
  );

  return base.copyWith(
    textTheme: text,
    primaryTextTheme: text,
    scaffoldBackgroundColor: isDark ? const Color(0xFF151817) : const Color(0xFFFAF7F0),
    appBarTheme: AppBarTheme(
      centerTitle: false,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: TextStyle(
        fontFamily: 'LXGWWenKai',
        fontSize: 20,
        fontWeight: FontWeight.w500,
        letterSpacing: 1.2,
        color: scheme.onSurface,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: isDark ? const Color(0xFF1F2523) : const Color(0xFFFFFDF8),
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    navigationBarTheme: NavigationBarThemeData(
      height: 74,
      elevation: 0,
      backgroundColor: isDark ? const Color(0xFF191E1C) : const Color(0xFFFFFDF8),
      surfaceTintColor: Colors.transparent,
      indicatorColor: scheme.primary.withOpacity(isDark ? 0.22 : 0.10),
      indicatorShape: const StadiumBorder(),
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return TextStyle(
          fontFamily: 'LXGWWenKai',
          fontSize: 11.5,
          letterSpacing: 0.8,
          fontWeight: selected ? FontWeight.w500 : FontWeight.w400,
          color: selected ? scheme.primary : scheme.onSurfaceVariant.withOpacity(0.75),
        );
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return IconThemeData(
          size: 24,
          color: selected ? scheme.primary : scheme.onSurfaceVariant.withOpacity(0.7),
        );
      }),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: isDark ? const Color(0xFF252B28) : const Color(0xFFF3F0E6),
      selectedColor: scheme.primary.withOpacity(isDark ? 0.30 : 0.13),
      side: BorderSide.none,
      shape: const StadiumBorder(),
      labelStyle: const TextStyle(fontFamily: 'LXGWWenKai', fontSize: 12.5, letterSpacing: 0.4),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(double.infinity, 52),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(
          fontFamily: 'LXGWWenKai', fontSize: 15.5, fontWeight: FontWeight.w500, letterSpacing: 1.2,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(
          fontFamily: 'LXGWWenKai', fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 1,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        side: BorderSide(color: scheme.outlineVariant),
        textStyle: const TextStyle(
          fontFamily: 'LXGWWenKai', fontSize: 14.5, fontWeight: FontWeight.w500, letterSpacing: 0.8,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: isDark ? const Color(0xFF232927) : const Color(0xFFF4F1E8),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      hintStyle: TextStyle(
        fontFamily: 'LXGWWenKai', fontSize: 14, letterSpacing: 0.3,
        color: scheme.onSurfaceVariant.withOpacity(0.55),
      ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: scheme.primary, width: 1.4),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: scheme.error, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: scheme.error, width: 1.4),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: isDark ? const Color(0xFF202624) : const Color(0xFFFFFDF8),
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      titleTextStyle: TextStyle(
        fontFamily: 'LXGWWenKai', fontSize: 18, fontWeight: FontWeight.w500,
        letterSpacing: 0.8, color: scheme.onSurface,
      ),
      contentTextStyle: TextStyle(
        fontFamily: 'LXGWWenKai', fontSize: 14, height: 1.6,
        letterSpacing: 0.3, color: scheme.onSurface.withOpacity(0.8),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: isDark ? const Color(0xFF2A332E) : const Color(0xFF2C3A34),
      contentTextStyle: const TextStyle(
        fontFamily: 'LXGWWenKai', fontSize: 13.5, color: Colors.white, letterSpacing: 0.4,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      insetPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
    ),
    dividerTheme: DividerThemeData(
      color: isDark ? const Color(0xFF343A37) : const Color(0xFFECE8DD),
      thickness: 1,
      space: 20,
    ),
    listTileTheme: ListTileThemeData(
      iconColor: scheme.onSurfaceVariant,
      titleTextStyle: TextStyle(
        fontFamily: 'LXGWWenKai', fontSize: 14.5, letterSpacing: 0.3, color: scheme.onSurface,
      ),
      subtitleTextStyle: TextStyle(
        fontFamily: 'LXGWWenKai', fontSize: 12, letterSpacing: 0.2,
        color: scheme.onSurfaceVariant.withOpacity(0.7),
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? Colors.white : null),
      trackColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? scheme.primary : null),
      trackOutlineColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? Colors.transparent : scheme.outlineVariant.withOpacity(0.6)),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      elevation: 2,
      highlightElevation: 4,
      backgroundColor: scheme.primary,
      foregroundColor: scheme.onPrimary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      showDragHandle: true,
      dragHandleColor: scheme.onSurfaceVariant.withOpacity(0.35),
      backgroundColor: isDark ? const Color(0xFF1F2523) : const Color(0xFFFFFDF8),
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: scheme.primary,
      linearTrackColor: isDark ? const Color(0xFF2C332F) : const Color(0xFFEFEBE0),
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {TargetPlatform.android: ZoomPageTransitionsBuilder()},
    ),
  );
}

