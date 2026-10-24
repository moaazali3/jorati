import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:medication_reminder/app/design_tokens.dart';

class AppTheme {
  static const Color _brandPrimary = Color(0xFF005F49);

  static ThemeData get lightTheme => _buildTheme(Brightness.light);

  static ThemeData get darkTheme => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final scheme = isDark
        ? const ColorScheme(
            brightness: Brightness.dark,
            primary: Color(0xFF7DD8CF),
            onPrimary: Color(0xFF003733),
            primaryContainer: Color(0xFF0F766E),
            onPrimaryContainer: Color(0xFFB8F2EA),
            secondary: Color(0xFFFFC56A),
            onSecondary: Color(0xFF4A2800),
            secondaryContainer: Color(0xFF6D4300),
            onSecondaryContainer: Color(0xFFFFDDB0),
            tertiary: Color(0xFFA7F3D0),
            onTertiary: Color(0xFF003824),
            tertiaryContainer: Color(0xFF145C4B),
            onTertiaryContainer: Color(0xFFC6F7DE),
            error: Color(0xFFFFB4AB),
            onError: Color(0xFF690005),
            errorContainer: Color(0xFF93000A),
            onErrorContainer: Color(0xFFFFDAD6),
            surface: Color(0xFF0B2B2A),
            onSurface: Color(0xFFE6F5F2),
            onSurfaceVariant: Color(0xFFB6CCC8),
            surfaceContainerLowest: Color(0xFF071F1E),
            surfaceContainerLow: Color(0xFF102F2D),
            surfaceContainer: Color(0xFF173936),
            surfaceContainerHigh: Color(0xFF214440),
            surfaceContainerHighest: Color(0xFF2B514D),
            outline: Color(0xFF809C97),
            outlineVariant: Color(0xFF435F5A),
            inverseSurface: Color(0xFFE6F5F2),
            onInverseSurface: Color(0xFF0B2B2A),
            inversePrimary: _brandPrimary,
          )
        : const ColorScheme(
            brightness: Brightness.light,
            primary: Color(0xFF005F49),
            onPrimary: Colors.white,
            primaryContainer: Color(0xFF0D7A5F),
            onPrimaryContainer: Colors.white,
            secondary: Color(0xFF10B981),
            onSecondary: Colors.white,
            secondaryContainer: Color(0xFF6CF8BB),
            onSecondaryContainer: Color(0xFF00714D),
            tertiary: Color(0xFF005888),
            onTertiary: Colors.white,
            tertiaryContainer: Color(0xFFE2EFFF),
            onTertiaryContainer: Color(0xFF005888),
            error: Color(0xFFBA1A1A),
            onError: Colors.white,
            errorContainer: Color(0xFFFFDAD6),
            onErrorContainer: Color(0xFF93000A),
            surface: Color(0xFFFAF8FF),
            onSurface: Color(0xFF131B2E),
            onSurfaceVariant: Color(0xFF3E4944),
            surfaceContainerLowest: Color(0xFFFFFFFF),
            surfaceContainerLow: Color(0xFFF2F3FF),
            surfaceContainer: Color(0xFFEAEDFF),
            surfaceContainerHigh: Color(0xFFE2E7FF),
            surfaceContainerHighest: Color(0xFFDAE2FD),
            outline: Color(0xFF6E7A74),
            outlineVariant: Color(0xFFBDC9C2),
            inverseSurface: Color(0xFF283044),
            onInverseSurface: Color(0xFFEEF0FF),
            inversePrimary: Color(0xFF7CD8B8),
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
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 34,
          fontWeight: FontWeight.w700,
          height: 1.29,
        ),
        displaySmall: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          height: 1.35,
        ),
        headlineLarge: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          height: 1.38,
        ),
        headlineMedium: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          height: 1.45,
        ),
        headlineSmall: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          height: 1.5,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          height: 1.4,
        ),
        titleMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          height: 1.44,
        ),
        titleSmall: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          height: 1.5,
        ),
        bodyLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w400,
          height: 1.55,
        ),
        bodyMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 1.6,
        ),
        labelLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          height: 1.44,
        ),
        labelMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          height: 1.5,
        ),
        labelSmall: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          height: 1.43,
        ),
      ),
      cardTheme: CardThemeData(
        color: isDark
            ? scheme.surfaceContainerLow
            : AppDesignTokens.surfaceWhite,
        shape: RoundedRectangleBorder(
          borderRadius: cardRadius,
          side: BorderSide(
            color: isDark ? scheme.outlineVariant : const Color(0xFFE2E8F0),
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
          foregroundColor: Colors.white,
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
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 3,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isDark
            ? scheme.surfaceContainerLow
            : AppDesignTokens.surfaceWhite,
        indicatorColor: isDark
            ? scheme.primary.withValues(alpha: 0.25)
            : const Color(0xFFA7F3D0).withValues(alpha: 0.55),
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
          color: isDark ? scheme.outlineVariant : const Color(0xFFCBD5E1),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: buttonRadius,
        ),
        labelStyle: TextStyle(
          color: scheme.onSurface,
          fontSize: 15,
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
        dayPeriodTextColor: Colors.white,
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
