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
// SEMANTIC THEME COLORS
// ==========================================

@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  final Color primarySoft;
  final Color selection;
  final Color searchSurface;
  final Color lavender;
  final Color avatarSurface;
  final Color paleLavender;

  final Color progressTrack;
  final Color progressBackground;

  final Color doneSurface;
  final Color inputSurface;
  final Color flowSurface;

  final Color danger;
  final Color dangerSoft;
  final Color dangerSurface;

  final Color warning;
  final Color warningSoft;

  final Color success;
  final Color successSoft;

  final Color priorityHigh;
  final Color onPriorityHigh;

  final Color priorityMedium;
  final Color onPriorityMedium;

  final Color priorityLow;
  final Color onPriorityLow;

  final Color completion;
  final Color onCompletion;

  const AppSemanticColors({
    required this.primarySoft,
    required this.selection,
    required this.searchSurface,
    required this.lavender,
    required this.avatarSurface,
    required this.paleLavender,
    required this.progressTrack,
    required this.progressBackground,
    required this.doneSurface,
    required this.inputSurface,
    required this.flowSurface,
    required this.danger,
    required this.dangerSoft,
    required this.dangerSurface,
    required this.warning,
    required this.warningSoft,
    required this.success,
    required this.successSoft,
    required this.priorityHigh,
    required this.onPriorityHigh,
    required this.priorityMedium,
    required this.onPriorityMedium,
    required this.priorityLow,
    required this.onPriorityLow,
    required this.completion,
    required this.onCompletion,
  });

  // LIGHT SEMANTIC COLORS

  static const light = AppSemanticColors(
    primarySoft: AppColors.primarySoft,
    selection: AppColors.selection,
    searchSurface: AppColors.searchSurface,
    lavender: AppColors.lavender,
    avatarSurface: AppColors.avatarSurface,
    paleLavender: AppColors.paleLavender,
    progressTrack: AppColors.progressTrack,
    progressBackground: AppColors.progressBackground,
    doneSurface: AppColors.doneSurface,
    inputSurface: AppColors.inputSurface,
    flowSurface: AppColors.flowSurface,
    danger: AppColors.danger,
    dangerSoft: AppColors.dangerSoft,
    dangerSurface: AppColors.dangerSurface,
    warning: AppColors.warning,
    warningSoft: AppColors.warningSoft,
    success: AppColors.success,
    successSoft: AppColors.successSoft,
    priorityHigh: AppColors.priorityHigh,
    onPriorityHigh: AppColors.onPriorityHigh,
    priorityMedium: AppColors.priorityMedium,
    onPriorityMedium: AppColors.onPriorityMedium,
    priorityLow: AppColors.priorityLow,
    onPriorityLow: AppColors.onPriorityLow,
    completion: AppColors.completion,
    onCompletion: AppColors.onCompletion,
  );

  // DARK SEMANTIC COLORS

  static const dark = AppSemanticColors(
    primarySoft: AppColors.darkPrimarySoft,
    selection: AppColors.darkSelection,
    searchSurface: AppColors.darkSearchSurface,
    lavender: AppColors.darkLavender,
    avatarSurface: AppColors.darkAvatarSurface,
    paleLavender: AppColors.darkPaleLavender,
    progressTrack: AppColors.darkProgressTrack,
    progressBackground: AppColors.darkProgressBackground,
    doneSurface: AppColors.darkDoneSurface,
    inputSurface: AppColors.darkInputSurface,
    flowSurface: AppColors.darkFlowSurface,
    danger: AppColors.darkDanger,
    dangerSoft: AppColors.darkDangerSoft,
    dangerSurface: AppColors.darkDangerSurface,
    warning: AppColors.darkWarning,
    warningSoft: AppColors.darkWarningSoft,
    success: AppColors.darkSuccess,
    successSoft: AppColors.darkSuccessSoft,
    priorityHigh: AppColors.darkPriorityHigh,
    onPriorityHigh: AppColors.darkOnPriorityHigh,
    priorityMedium: AppColors.darkPriorityMedium,
    onPriorityMedium: AppColors.darkOnPriorityMedium,
    priorityLow: AppColors.darkPriorityLow,
    onPriorityLow: AppColors.darkOnPriorityLow,
    completion: AppColors.darkCompletion,
    onCompletion: AppColors.darkOnCompletion,
  );

  // Retrieve semantic colors from the active theme.

  static AppSemanticColors of(BuildContext context) {
    return Theme.of(context).extension<AppSemanticColors>()!;
  }

  @override
  AppSemanticColors copyWith({
    Color? primarySoft,
    Color? selection,
    Color? searchSurface,
    Color? lavender,
    Color? avatarSurface,
    Color? paleLavender,
    Color? progressTrack,
    Color? progressBackground,
    Color? doneSurface,
    Color? inputSurface,
    Color? flowSurface,
    Color? danger,
    Color? dangerSoft,
    Color? dangerSurface,
    Color? warning,
    Color? warningSoft,
    Color? success,
    Color? successSoft,
    Color? priorityHigh,
    Color? onPriorityHigh,
    Color? priorityMedium,
    Color? onPriorityMedium,
    Color? priorityLow,
    Color? onPriorityLow,
    Color? completion,
    Color? onCompletion,
  }) {
    return AppSemanticColors(
      primarySoft: primarySoft ?? this.primarySoft,
      selection: selection ?? this.selection,
      searchSurface: searchSurface ?? this.searchSurface,
      lavender: lavender ?? this.lavender,
      avatarSurface: avatarSurface ?? this.avatarSurface,
      paleLavender: paleLavender ?? this.paleLavender,
      progressTrack: progressTrack ?? this.progressTrack,
      progressBackground: progressBackground ?? this.progressBackground,
      doneSurface: doneSurface ?? this.doneSurface,
      inputSurface: inputSurface ?? this.inputSurface,
      flowSurface: flowSurface ?? this.flowSurface,
      danger: danger ?? this.danger,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      dangerSurface: dangerSurface ?? this.dangerSurface,
      warning: warning ?? this.warning,
      warningSoft: warningSoft ?? this.warningSoft,
      success: success ?? this.success,
      successSoft: successSoft ?? this.successSoft,
      priorityHigh: priorityHigh ?? this.priorityHigh,
      onPriorityHigh: onPriorityHigh ?? this.onPriorityHigh,
      priorityMedium: priorityMedium ?? this.priorityMedium,
      onPriorityMedium: onPriorityMedium ?? this.onPriorityMedium,
      priorityLow: priorityLow ?? this.priorityLow,
      onPriorityLow: onPriorityLow ?? this.onPriorityLow,
      completion: completion ?? this.completion,
      onCompletion: onCompletion ?? this.onCompletion,
    );
  }

  @override
  AppSemanticColors lerp(ThemeExtension<AppSemanticColors>? other, double t) {
    if (other is! AppSemanticColors) {
      return this;
    }

    return AppSemanticColors(
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      selection: Color.lerp(selection, other.selection, t)!,
      searchSurface: Color.lerp(searchSurface, other.searchSurface, t)!,
      lavender: Color.lerp(lavender, other.lavender, t)!,
      avatarSurface: Color.lerp(avatarSurface, other.avatarSurface, t)!,
      paleLavender: Color.lerp(paleLavender, other.paleLavender, t)!,
      progressTrack: Color.lerp(progressTrack, other.progressTrack, t)!,
      progressBackground: Color.lerp(
        progressBackground,
        other.progressBackground,
        t,
      )!,
      doneSurface: Color.lerp(doneSurface, other.doneSurface, t)!,
      inputSurface: Color.lerp(inputSurface, other.inputSurface, t)!,
      flowSurface: Color.lerp(flowSurface, other.flowSurface, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      dangerSoft: Color.lerp(dangerSoft, other.dangerSoft, t)!,
      dangerSurface: Color.lerp(dangerSurface, other.dangerSurface, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningSoft: Color.lerp(warningSoft, other.warningSoft, t)!,
      success: Color.lerp(success, other.success, t)!,
      successSoft: Color.lerp(successSoft, other.successSoft, t)!,
      priorityHigh: Color.lerp(priorityHigh, other.priorityHigh, t)!,
      onPriorityHigh: Color.lerp(onPriorityHigh, other.onPriorityHigh, t)!,
      priorityMedium: Color.lerp(priorityMedium, other.priorityMedium, t)!,
      onPriorityMedium: Color.lerp(
        onPriorityMedium,
        other.onPriorityMedium,
        t,
      )!,
      priorityLow: Color.lerp(priorityLow, other.priorityLow, t)!,
      onPriorityLow: Color.lerp(onPriorityLow, other.onPriorityLow, t)!,
      completion: Color.lerp(completion, other.completion, t)!,
      onCompletion: Color.lerp(onCompletion, other.onCompletion, t)!,
    );
  }
}

// ==========================================
// APPLICATION THEMES
// ==========================================

abstract final class AppTheme {
  static final ThemeData light = _build(Brightness.light);
  static final ThemeData dark = _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isLight = brightness == Brightness.light;

    final semanticColors = isLight
        ? AppSemanticColors.light
        : AppSemanticColors.dark;

    final colors =
        ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: brightness,
        ).copyWith(
          primary: isLight ? AppColors.primary : AppColors.darkPrimary,

          onPrimary: isLight ? AppColors.surface : AppColors.darkBackground,

          primaryContainer: semanticColors.primarySoft,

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

          error: semanticColors.danger,
        );

    final background = isLight
        ? AppColors.background
        : AppColors.darkBackground;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colors,
      scaffoldBackgroundColor: background,

      // Register custom semantic colors.
      extensions: <ThemeExtension<dynamic>>[semanticColors],

      // App Bar
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: colors.onSurface,
        elevation: 0,
        surfaceTintColor: AppColors.transparent,
      ),

      // Cards
      cardTheme: CardThemeData(
        color: colors.surface,
        margin: EdgeInsets.zero,
        elevation: 1,
        surfaceTintColor: AppColors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.card),
        ),
      ),

      // Bottom Navigation Bar
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surface,
        indicatorColor: semanticColors.selection,
        surfaceTintColor: AppColors.transparent,
      ),

      // Input Fields
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: semanticColors.inputSurface,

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
        surfaceTintColor: AppColors.transparent,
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
          color: AppColors.cardShadow,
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
