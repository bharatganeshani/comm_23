import 'package:material_ui/material_ui.dart';

class AppColors {
  // Light mode colors
  static const Color primary = Color(0xFF1E5BFF);
  static const Color primaryDark = Color(0xFF1344CC);
  static const Color primarySoft = Color(0xFFEEF3FF);
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color border = Color(0xFFE2E8F0);
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFD97706);
  static const Color error = Color(0xFFDC2626);

  // Dark mode colors
  static const Color darkBackground = Color(0xFF0F172A);
  static const Color darkSurface = Color(0xFF1E293B);
  static const Color darkSurfaceVariant = Color(0xFF334155);
  static const Color darkTextPrimary = Color(0xFFF8FAFC);
  static const Color darkTextSecondary = Color(0xFF94A3B8);
  static const Color darkBorder = Color(0xFF334155);
  static const Color darkPrimarySoft = Color(0xFF1E3A5F);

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
      background: AppColors.background,
      surface: AppColors.surface,
      primary: AppColors.primary,
      secondary: AppColors.textSecondary,
      border: AppColors.border,
      textPrimary: AppColors.textPrimary,
      textSecondary: AppColors.textSecondary,
      onPrimary: Colors.white,
      onSurface: AppColors.textPrimary,
      error: AppColors.error,
    );
  }

  static ThemeData _buildDarkTheme() {
    return _buildTheme(
      brightness: Brightness.dark,
      background: AppColors.darkBackground,
      surface: AppColors.darkSurface,
      primary: AppColors.primary,
      secondary: AppColors.darkTextSecondary,
      border: AppColors.darkBorder,
      textPrimary: AppColors.darkTextPrimary,
      textSecondary: AppColors.darkTextSecondary,
      onPrimary: AppColors.darkTextPrimary,
      onSurface: AppColors.darkTextPrimary,
      error: AppColors.error,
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

    final cardBorderRadius = brightness == Brightness.light ? 8.0 : 16.0;
    final cardBorderWidth = brightness == Brightness.light ? 0.5 : 1.0;
    final minButtonHeight = brightness == Brightness.light ? 48.0 : 50.0;

    return base.copyWith(
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme(
        backgroundColor: brightness == Brightness.light ? background : AppColors.darkSurface,
        foregroundColor: brightness == Brightness.light ? textPrimary : AppColors.darkTextPrimary,
        elevation: 0,
        scrolledUnderElevation: brightness == Brightness.light ? 0 : 0.5,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: brightness == Brightness.light ? textPrimary : AppColors.darkTextPrimary,
          fontSize: 18,
          fontWeight: brightness == Brightness.light ? FontWeight.w600 : FontWeight.w700,
          letterSpacing: brightness == Brightness.light ? 0 : -0.2,
          fontFamily: 'Fraunces',
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardBorderRadius),
          side: BorderSide(color: border, width: cardBorderWidth),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: TextStyle(
          color: textSecondary,
          fontSize: 14,
          fontFamily: 'InstrumentSans',
        ),
        labelStyle: TextStyle(
          color: textSecondary,
          fontSize: 14,
          fontFamily: 'InstrumentSans',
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
          minimumSize: Size(double.infinity, minButtonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            fontFamily: 'InstrumentSans',
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: brightness == Brightness.light ? primary : textPrimary,
          side: BorderSide(color: brightness == Brightness.light ? primary : textPrimary),
          minimumSize: Size(double.infinity, minButtonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            fontFamily: 'InstrumentSans',
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: brightness == Brightness.light ? background : AppColors.darkSurface,
        indicatorColor: brightness == Brightness.light ? Colors.transparent : AppColors.darkPrimarySoft,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected
                ? (brightness == Brightness.light ? primary : AppColors.primary)
                : secondary,
            fontFamily: 'InstrumentSans',
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 22,
            color: selected
                ? (brightness == Brightness.light ? primary : AppColors.primary)
                : secondary,
          );
        }),
      ),
      textTheme: base.textTheme.copyWith(
        headlineMedium: TextStyle(
          color: textPrimary,
          fontSize: brightness == Brightness.light ? 26 : 24,
          fontWeight: brightness == Brightness.light ? FontWeight.w600 : FontWeight.w700,
          letterSpacing: brightness == Brightness.light ? 0 : -0.4,
          fontFamily: 'Fraunces',
        ),
        headlineSmall: TextStyle(
          color: textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          fontFamily: 'Fraunces',
        ),
        titleLarge: TextStyle(
          color: textPrimary,
          fontSize: 18,
          fontWeight: brightness == Brightness.light ? FontWeight.w600 : FontWeight.w700,
          letterSpacing: brightness == Brightness.light ? 0 : -0.2,
          fontFamily: 'Fraunces',
        ),
        titleMedium: TextStyle(
          color: textPrimary,
          fontSize: 15,
          fontWeight: FontWeight.w600,
          fontFamily: 'Fraunces',
        ),
        bodyLarge: TextStyle(
          color: textPrimary,
          fontSize: 15,
          fontFamily: 'InstrumentSans',
        ),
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
      ),
      dividerTheme: DividerThemeData(
        color: border,
        thickness: 1,
        space: 1,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
      ),
    );
  }
}
