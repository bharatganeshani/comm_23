import 'package:flutter/material.dart';
import 'palette.dart';

class AppColors {
  // Light mode colors (from LightPalette)
  static const Color primary = LightPalette.primary;
  static const Color primaryDark = Color(0xFF1F3A4A);
  static const Color primarySoft = Color(0xFFE8EDF2);
  static const Color background = LightPalette.background;
  static const Color surface = LightPalette.surface;
  static const Color textPrimary = LightPalette.primary;
  static const Color textSecondary = LightPalette.secondary;
  static const Color border = LightPalette.border;

  // Semantic colors used in both themes
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFD97706);
  static const Color error = Color(0xFFDC2626);

  // Backward compatibility aliases for old color names
  static const Color beige = background;
  static const Color navy = textPrimary;
  static const Color slateText = textSecondary;
  static const Color skyBlue = border;
  static const Color danger = error;
  static const Color white = surface;
  static const Color slate = border;
  static const Color textPrimaryLight = textPrimary;
  static const Color textSecondaryLight = textSecondary;
}

class AppTheme {
  static ThemeData get light => _buildLightTheme();
  static ThemeData get dark => _buildDarkTheme();

  static ThemeData _buildLightTheme() {
    return _buildTheme(
      brightness: Brightness.light,
      background: LightPalette.background,
      surface: LightPalette.surface,
      primary: LightPalette.primary,
      secondary: LightPalette.secondary,
      border: LightPalette.border,
      textPrimary: LightPalette.primary,
      textSecondary: LightPalette.secondary,
      onPrimary: Colors.white,
      onSurface: LightPalette.primary,
      error: AppColors.error,
    );
  }

  static ThemeData _buildDarkTheme() {
    return _buildTheme(
      brightness: Brightness.dark,
      background: DarkPalette.background,
      surface: DarkPalette.surface,
      primary: DarkPalette.primary,
      secondary: DarkPalette.secondary,
      border: DarkPalette.border,
      textPrimary: DarkPalette.text,
      textSecondary: DarkPalette.secondary,
      onPrimary: DarkPalette.text,
      onSurface: DarkPalette.text,
      error: DarkPalette.primary,
    );
  }

  static ThemeData _buildTheme({
    required Brightness brightness,
    required Color background,
    required Color surface,
    required Color primary,
    required Color secondary,
    required Color border,
    required Color textPrimary,
    required Color textSecondary,
    required Color onPrimary,
    required Color onSurface,
    required Color error,
  }) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: primary,
        onPrimary: onPrimary,
        surface: surface,
        onSurface: onSurface,
        outline: border,
        error: error,
        onError: onPrimary,
        secondary: secondary,
        onSecondary: onPrimary,
        tertiary: primary,
        onTertiary: onPrimary,
      ),
      scaffoldBackgroundColor: background,
    );

    return base.copyWith(
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          fontFamily: 'Fraunces',
          letterSpacing: -0.2,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: border,
        thickness: 1,
        space: 1,
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: border, width: 0.5),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: TextStyle(
          color: textSecondary,
          fontSize: 14,
        ),
        labelStyle: TextStyle(
          color: textSecondary,
          fontSize: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: error, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          elevation: 0,
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, fontFamily: 'InstrumentSans'),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: brightness == Brightness.light ? primary : textPrimary,
          minimumSize: const Size(double.infinity, 48),
          side: BorderSide(color: border, width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, fontFamily: 'InstrumentSans', color: brightness == Brightness.light ? primary : textPrimary),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: brightness == Brightness.light
            ? LightPalette.primary.withOpacity(0.15)
            : DarkPalette.primary,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w500 : FontWeight.w500,
            fontFamily: 'InstrumentSans',
            color: selected ? (brightness == Brightness.light ? primary : textPrimary) : textSecondary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 22,
            color: selected ? (brightness == Brightness.light ? primary : textPrimary) : textSecondary,
          );
        }),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: brightness == Brightness.light ? primary : textPrimary,
        unselectedItemColor: textSecondary,
        selectedLabelStyle: const TextStyle(
          fontFamily: 'InstrumentSans',
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontFamily: 'InstrumentSans',
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      textTheme: base.textTheme.copyWith(
        headlineMedium: TextStyle(
          color: textPrimary,
          fontSize: 24,
          fontWeight: FontWeight.w700,
          fontFamily: 'Fraunces',
          letterSpacing: -0.4,
        ),
        titleLarge: TextStyle(
          color: textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          fontFamily: 'Fraunces',
          letterSpacing: -0.2,
        ),
        titleMedium: TextStyle(
          color: textPrimary,
          fontSize: 15,
          fontWeight: FontWeight.w600,
          fontFamily: 'Fraunces',
        ),
        bodyLarge: TextStyle(color: textPrimary, fontSize: 15, fontFamily: 'InstrumentSans'),
        bodyMedium: TextStyle(
          color: textSecondary,
          fontSize: 14,
          fontFamily: 'InstrumentSans',
        ),
        bodySmall: TextStyle(
          color: textSecondary,
          fontSize: 12,
          fontFamily: 'InstrumentSans',
        ),
        labelLarge: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, fontFamily: 'InstrumentSans'),
        labelMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, fontFamily: 'InstrumentSans'),
        labelSmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, fontFamily: 'InstrumentSans'),
      ),
    );
  }
}