import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:medication_reminder/app/design_tokens.dart';

class AppTheme {
  static ThemeData get lightTheme => lightThemeFor(const Locale('ar'));

  static ThemeData get darkTheme => darkThemeFor(const Locale('ar'));

  static ThemeData lightThemeFor([Locale? locale]) =>
      _buildTheme(Brightness.light, locale);

  static ThemeData darkThemeFor([Locale? locale]) =>
      _buildTheme(Brightness.dark, locale);

  static ThemeData _buildTheme(Brightness brightness, [Locale? locale]) {
    final isDark = brightness == Brightness.dark;
    final isArabic = (locale?.languageCode ?? 'ar') == 'ar';
    final primaryFont = isArabic ? 'Noto Sans Arabic' : 'Noto Sans';
    final fallbackFonts = isArabic
        ? const ['Noto Sans', 'Noto Sans Arabic']
        : const ['Noto Sans Arabic', 'Noto Sans'];

    final scheme = isDark
        ? const ColorScheme(
            brightness: Brightness.dark,
            primary: AppDesignTokens.primaryDark,
            onPrimary: AppDesignTokens.onPrimaryDark,
            primaryContainer: AppDesignTokens.primaryContainerDark,
            onPrimaryContainer: AppDesignTokens.onPrimaryContainerDark,
            secondary: AppDesignTokens.secondaryDark,
            onSecondary: AppDesignTokens.onSecondaryDark,
            secondaryContainer: AppDesignTokens.secondaryContainerDark,
            onSecondaryContainer: AppDesignTokens.onSecondaryContainerDark,
            tertiary: AppDesignTokens.tertiaryDark,
            onTertiary: AppDesignTokens.onTertiaryDark,
            tertiaryContainer: AppDesignTokens.tertiaryContainerDark,
            onTertiaryContainer: AppDesignTokens.onTertiaryContainerDark,
            error: AppDesignTokens.errorDark,
            onError: AppDesignTokens.onErrorDark,
            errorContainer: AppDesignTokens.errorContainerDark,
            onErrorContainer: AppDesignTokens.onErrorContainerDark,
            surface: AppDesignTokens.surfaceDark,
            onSurface: AppDesignTokens.onSurfaceDark,
            onSurfaceVariant: AppDesignTokens.onSurfaceVariantDark,
            surfaceContainerLowest: AppDesignTokens.surfaceContainerLowestDark,
            surfaceContainerLow: AppDesignTokens.surfaceContainerLowDark,
            surfaceContainer: AppDesignTokens.surfaceContainerDark,
            surfaceContainerHigh: AppDesignTokens.surfaceContainerHighDark,
            surfaceContainerHighest: AppDesignTokens.surfaceContainerHighestDark,
            outline: AppDesignTokens.outlineDark,
            outlineVariant: AppDesignTokens.outlineVariantDark,
            inverseSurface: AppDesignTokens.inverseSurfaceDark,
            onInverseSurface: AppDesignTokens.inverseOnSurfaceDark,
            inversePrimary: AppDesignTokens.inversePrimaryDark,
          )
        : const ColorScheme(
            brightness: Brightness.light,
            primary: AppDesignTokens.primary,
            onPrimary: AppDesignTokens.onPrimary,
            primaryContainer: AppDesignTokens.primaryContainer,
            onPrimaryContainer: AppDesignTokens.onPrimaryContainer,
            secondary: AppDesignTokens.statusSuccess,
            onSecondary: AppDesignTokens.onSecondary,
            secondaryContainer: AppDesignTokens.secondaryContainer,
            onSecondaryContainer: AppDesignTokens.onSecondaryContainer,
            tertiary: AppDesignTokens.tertiary,
            onTertiary: AppDesignTokens.onTertiary,
            tertiaryContainer: AppDesignTokens.tertiaryContainer,
            onTertiaryContainer: AppDesignTokens.onTertiaryContainer,
            error: AppDesignTokens.criticalRed,
            onError: AppDesignTokens.onPrimary,
            errorContainer: AppDesignTokens.criticalRedContainer,
            onErrorContainer: AppDesignTokens.onCriticalRedContainer,
            surface: AppDesignTokens.surface,
            onSurface: AppDesignTokens.onSurface,
            onSurfaceVariant: AppDesignTokens.onSurfaceVariant,
            surfaceContainerLowest: AppDesignTokens.surfaceContainerLowest,
            surfaceContainerLow: AppDesignTokens.surfaceContainerLow,
            surfaceContainer: AppDesignTokens.surfaceContainer,
            surfaceContainerHigh: AppDesignTokens.surfaceContainerHigh,
            surfaceContainerHighest: AppDesignTokens.surfaceContainerHighest,
            outline: AppDesignTokens.outline,
            outlineVariant: AppDesignTokens.outlineVariant,
            inverseSurface: AppDesignTokens.inverseSurface,
            onInverseSurface: AppDesignTokens.inverseOnSurface,
            inversePrimary: AppDesignTokens.inversePrimary,
          );

    final cardRadius = BorderRadius.circular(AppDesignTokens.radiusLarge);
    final buttonRadius = BorderRadius.circular(AppDesignTokens.radiusPill);
    final inputRadius = BorderRadius.circular(AppDesignTokens.radiusMedium);
    final border = OutlineInputBorder(
      borderRadius: inputRadius,
      borderSide: BorderSide(color: scheme.outlineVariant),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: primaryFont,
      fontFamilyFallback: fallbackFonts,
      scaffoldBackgroundColor: scheme.surface,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: _AccessibleFadeThroughBuilder(),
        },
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: scheme.onSurface,
          fontFamily: primaryFont,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),
      textTheme: TextTheme(
        displayLarge: TextStyle(
          fontFamily: primaryFont,
          fontSize: 34,
          fontWeight: FontWeight.w700,
          height: 1.29,
        ),
        displayMedium: TextStyle(
          fontFamily: primaryFont,
          fontSize: 32,
          fontWeight: FontWeight.w700,
          height: 1.35,
        ),
        displaySmall: TextStyle(
          fontFamily: primaryFont,
          fontSize: 28,
          fontWeight: FontWeight.w700,
          height: 1.36,
        ),
        headlineLarge: TextStyle(
          fontFamily: primaryFont,
          fontSize: 26,
          fontWeight: FontWeight.w700,
          height: 1.38,
        ),
        headlineMedium: TextStyle(
          fontFamily: primaryFont,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          height: 1.45,
        ),
        headlineSmall: TextStyle(
          fontFamily: primaryFont,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          height: 1.5,
        ),
        titleLarge: TextStyle(
          fontFamily: primaryFont,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          height: 1.5,
        ),
        titleMedium: TextStyle(
          fontFamily: primaryFont,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          height: 1.55,
        ),
        titleSmall: TextStyle(
          fontFamily: primaryFont,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          height: 1.5,
        ),
        bodyLarge: TextStyle(
          fontFamily: primaryFont,
          fontSize: 18,
          fontWeight: FontWeight.w400,
          height: 1.55,
        ),
        bodyMedium: TextStyle(
          fontFamily: primaryFont,
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 1.625,
        ),
        bodySmall: TextStyle(
          fontFamily: primaryFont,
          fontSize: 14,
          fontWeight: FontWeight.w400,
          height: 1.5,
        ),
        labelLarge: TextStyle(
          fontFamily: primaryFont,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          height: 1.44,
        ),
        labelMedium: TextStyle(
          fontFamily: primaryFont,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          height: 1.5,
        ),
        labelSmall: TextStyle(
          fontFamily: primaryFont,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          height: 1.43,
        ),
      ).apply(
        bodyColor: scheme.onSurface,
        displayColor: scheme.onSurface,
      ),
      cardTheme: CardThemeData(
        color: isDark
            ? scheme.surfaceContainerLow
            : AppDesignTokens.surfaceWhite,
        shape: RoundedRectangleBorder(
          borderRadius: cardRadius,
          side: BorderSide(
            color: isDark ? scheme.outlineVariant : AppDesignTokens.borderSubtle,
          ),
        ),
        elevation: 0,
        margin: EdgeInsets.zero,
        surfaceTintColor: Colors.transparent,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
        errorBorder: border.copyWith(
          borderSide: BorderSide(color: scheme.error),
        ),
        focusedErrorBorder: border.copyWith(
          borderSide: BorderSide(color: scheme.error, width: 2),
        ),
        filled: true,
        fillColor: isDark
            ? scheme.surfaceContainerLow
            : AppDesignTokens.surfaceWhite,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppDesignTokens.space16,
          vertical: AppDesignTokens.space16,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(
            AppDesignTokens.minTouchTargetSize,
          ),
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          shape: RoundedRectangleBorder(borderRadius: buttonRadius),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size.fromHeight(
            AppDesignTokens.minTouchTargetSize,
          ),
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          shape: RoundedRectangleBorder(borderRadius: buttonRadius),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(
            AppDesignTokens.secondaryTouchTargetSize,
          ),
          foregroundColor: scheme.primary,
          side: BorderSide(color: scheme.primary, width: 2),
          shape: RoundedRectangleBorder(borderRadius: buttonRadius),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 3,
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? scheme.primaryContainer
                : scheme.surfaceContainerLow,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? scheme.onPrimaryContainer
                : scheme.onSurface,
          ),
          side: WidgetStatePropertyAll(BorderSide(color: scheme.outlineVariant)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isDark
            ? scheme.surfaceContainerLow
            : AppDesignTokens.surfaceWhite,
        indicatorColor: isDark
            ? scheme.primary.withValues(alpha: 0.25)
            : scheme.secondaryContainer.withValues(alpha: 0.55),
        height: 80,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? scheme.primary
                : scheme.onSurfaceVariant,
            size: 26,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontSize: 14,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
            color: states.contains(WidgetState.selected)
                ? scheme.primary
                : scheme.onSurfaceVariant,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: isDark
            ? scheme.surfaceContainerLow
            : AppDesignTokens.surfaceWhite,
        selectedColor: scheme.primaryContainer,
        side: BorderSide(
          color: scheme.outlineVariant,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: buttonRadius,
        ),
        labelStyle: TextStyle(
          color: scheme.onSurface,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        secondaryLabelStyle: TextStyle(
          color: scheme.onPrimaryContainer,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: scheme.surfaceContainerHigh,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: scheme.surfaceContainerHigh,
        hourMinuteColor: scheme.surfaceContainerHighest,
        hourMinuteTextColor: scheme.onSurface,
        dialHandColor: scheme.primary,
        dialBackgroundColor: scheme.surfaceContainerHighest,
        dialTextColor: scheme.onSurface,
        dayPeriodColor: scheme.primaryContainer,
        dayPeriodTextColor: scheme.onPrimaryContainer,
        entryModeIconColor: scheme.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: scheme.surfaceContainerHighest,
        circularTrackColor: scheme.surfaceContainerHighest,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: TextStyle(color: scheme.onInverseSurface),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: inputRadius),
      ),
    );
  }
}

class _AccessibleFadeThroughBuilder extends PageTransitionsBuilder {
  const _AccessibleFadeThroughBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T>? route,
    BuildContext? context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (context == null ||
        (MediaQuery.maybeOf(context)?.disableAnimations ?? false)) {
      return child;
    }
    return FadeThroughTransition(
      animation: animation,
      secondaryAnimation: secondaryAnimation,
      fillColor: Theme.of(context).colorScheme.surface,
      child: child,
    );
  }
}
