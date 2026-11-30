// ignore: deprecated_member_use
import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const seed = Color(0xFF658A6D);

  static ThemeData light({ColorScheme? dynamicScheme}) {
    final base = dynamicScheme ?? ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
    ).copyWith(
      primary: const Color(0xFF658A6D),
      onPrimary: Colors.white,
      secondary: const Color(0xFFA6B89E),
      onSecondary: const Color(0xFF202A20),
      surface: const Color(0xFFFAF8F5),
      error: const Color(0xFFBA1A1A),
      tertiary: const Color(0xFFD8E6D0),
    );
    return _build(base, const Color(0xFFF8F6F2));
  }

  static ThemeData dark({ColorScheme? dynamicScheme}) {
    final base = dynamicScheme ?? ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.dark,
    ).copyWith(
      primary: const Color(0xFFAFCDA3),
      onPrimary: const Color(0xFF1C2A1D),
      secondary: const Color(0xFF8FA585),
      surface: const Color(0xFF101412),
      onSurface: const Color(0xFFE4E9E1),
      error: const Color(0xFFFFB4AB),
      tertiary: const Color(0xFF263228),
    );
    return _build(base, const Color(0xFF0B0F0D));
  }

  static ThemeData _build(ColorScheme scheme, Color background) {
    final dark = scheme.brightness == Brightness.dark;
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      brightness: scheme.brightness,
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: background,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: dark ? scheme.surface : scheme.surface,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: dark ? scheme.surfaceContainerHighest.withValues(alpha: .35) : scheme.surfaceContainerHighest.withValues(alpha: .55),
        hintStyle: TextStyle(color: scheme.onSurfaceVariant),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide(color: scheme.primary, width: 1.4)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surface,
        indicatorColor: scheme.secondaryContainer,
        elevation: 0,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: TextStyle(color: scheme.onInverseSurface),
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant.withValues(alpha: .45), thickness: 1, space: 1),
    );
  }
}

abstract final class AppThemeController {
  static final ValueNotifier<ThemeMode> mode = ValueNotifier(ThemeMode.system);
  static final ValueNotifier<bool> dynamicColors = ValueNotifier(true);
}
