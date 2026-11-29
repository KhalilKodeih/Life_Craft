import 'package:flutter/material.dart';

import 'app_colors.dart';

// ==========================================
// SPACING
// ==========================================

abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 20.0;
  static const xxl = 24.0;
}

// ==========================================
// BORDER RADIUS
// ==========================================

abstract final class AppRadii {
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const card = 18.0;
  static const input = 13.0;
  static const checkbox = 6.0;
  static const sheet = 26.0;
  static const tab = 28.0;
  static const selectedTab = 24.0;
  static const action = 14.0;
  static const pill = 999.0;
}

// ==========================================
// APPLICATION THEMES
// ==========================================

abstract final class AppTheme {
  static final ThemeData light = _build(Brightness.light);
  static final ThemeData dark = _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isLight = brightness == Brightness.light;

    final colors =
        ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: brightness,
        ).copyWith(
          primary: isLight ? AppColors.primary : AppColors.darkPrimary,

          onPrimary: isLight ? Colors.white : AppColors.darkBackground,

          primaryContainer: isLight
              ? AppColors.primarySoft
              : AppColors.darkPrimarySoft,

          onPrimaryContainer: isLight
              ? AppColors.primary
              : AppColors.darkTextPrimary,

          surface: isLight ? AppColors.surface : AppColors.darkSurface,

          onSurface: isLight
              ? AppColors.textPrimary
              : AppColors.darkTextPrimary,

          onSurfaceVariant: isLight
              ? AppColors.textMuted
              : AppColors.darkTextMuted,

          outline: isLight ? AppColors.border : AppColors.darkBorder,

          error: isLight ? AppColors.danger : AppColors.darkDanger,
        );

    final background = isLight
        ? AppColors.background
        : AppColors.darkBackground;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colors,
      scaffoldBackgroundColor: background,

      // App Bar
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: colors.onSurface,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),

      // Cards
      cardTheme: CardThemeData(
        color: colors.surface,
        margin: EdgeInsets.zero,
        elevation: 1,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.card),
        ),
      ),

      // Bottom Navigation Bar
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surface,
        indicatorColor: isLight ? AppColors.selection : AppColors.darkSelection,
        surfaceTintColor: Colors.transparent,
      ),

      // Input Fields
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isLight
            ? AppColors.inputSurface
            : AppColors.darkInputSurface,

        hintStyle: TextStyle(color: colors.onSurfaceVariant),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.input),
          borderSide: BorderSide(color: colors.outline),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.input),
          borderSide: BorderSide(color: colors.outline),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.input),
          borderSide: BorderSide(color: colors.primary, width: 1.5),
        ),
      ),

      // Bottom Sheets
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surface,
        modalBackgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadii.sheet),
          ),
        ),
      ),

      // Checkboxes
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.checkbox),
        ),
      ),

      // Dividers
      dividerColor: colors.outline,

      // Icons
      iconTheme: IconThemeData(color: colors.onSurface),
    );
  }
}

// ==========================================
// REUSABLE DECORATIONS
// ==========================================

abstract final class AppDecorations {
  static BoxDecoration card({BuildContext? context, Color? color}) {
    final colors = context != null ? Theme.of(context).colorScheme : null;

    return BoxDecoration(
      color: color ?? colors?.surface ?? AppColors.surface,

      borderRadius: BorderRadius.circular(AppRadii.card),

      border: Border.all(color: colors?.outline ?? AppColors.border),

      boxShadow: const [
        BoxShadow(
          color: Color(0x08000000),
          blurRadius: 4,
          offset: Offset(0, 2),
        ),
      ],
    );
  }

  static BoxDecoration pill({required Color color}) => BoxDecoration(
    color: color,
    borderRadius: BorderRadius.circular(AppRadii.pill),
  );
}
