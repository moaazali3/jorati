import 'package:flutter/material.dart';

abstract class AppDesignTokens {
  // Brand colors - Serene Medical Care (DESIGN.md)
  static const Color primary = Color(0xFF005F49);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFF0D7A5F);
  static const Color onPrimaryContainer = Color(0xFFA8FFDF);

  static const Color primaryFixed = Color(0xFF98F4D3);
  static const Color primaryFixedDim = Color(0xFF7CD8B8);
  static const Color onPrimaryFixed = Color(0xFF002117);
  static const Color onPrimaryFixedVariant = Color(0xFF00513E);

  static const Color secondary = Color(0xFF006C49);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFF6CF8BB);
  static const Color onSecondaryContainer = Color(0xFF00714D);

  static const Color secondaryFixed = Color(0xFF6FFBBE);
  static const Color secondaryFixedDim = Color(0xFF4EDEA3);
  static const Color onSecondaryFixed = Color(0xFF002113);
  static const Color onSecondaryFixedVariant = Color(0xFF005236);

  static const Color tertiary = Color(0xFF005888);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFF1971A9);
  static const Color onTertiaryContainer = Color(0xFFE2EFFF);

  static const Color tertiaryFixed = Color(0xFFCDE5FF);
  static const Color tertiaryFixedDim = Color(0xFF94CCFF);
  static const Color onTertiaryFixed = Color(0xFF001D32);
  static const Color onTertiaryFixedVariant = Color(0xFF004B74);

  static const Color surface = Color(0xFFFAF8FF);
  static const Color surfaceCream = Color(0xFFF8FAF9);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color surfaceDim = Color(0xFFD2D9F4);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF2F3FF);
  static const Color surfaceContainer = Color(0xFFEAEDFF);
  static const Color surfaceContainerHigh = Color(0xFFE2E7FF);
  static const Color surfaceContainerHighest = Color(0xFFDAE2FD);

  static const Color onSurface = Color(0xFF131B2E);
  static const Color onSurfaceVariant = Color(0xFF3E4944);

  // Reconciled with DESIGN.md:
  // inverseSurface #283044, inverseOnSurface #EEF0FF (contrast > 12:1, passes AAA)
  static const Color inverseSurface = Color(0xFF283044);
  static const Color inverseOnSurface = Color(0xFFEEF0FF);
  static const Color inversePrimary = Color(0xFF7CD8B8);

  // outline #6E7A74, outlineVariant #BDC9C2, borderSubtle #E2E8F0
  static const Color outline = Color(0xFF6E7A74);
  static const Color outlineVariant = Color(0xFFBDC9C2);
  static const Color borderSubtle = Color(0xFFE2E8F0);

  // Status indicators (DESIGN.md)
  static const Color statusSuccess = Color(0xFF10B981);
  static const Color statusWarning = Color(0xFFF59E0B);
  static const Color statusDanger = Color(0xFFEF4444);
  static const Color statusOverdue = Color(0xFF991B1B);

  // Status convenience aliases
  static const Color success = statusSuccess;
  static const Color warning = statusWarning;
  static const Color danger = statusDanger;
  static const Color dangerOverdue = statusOverdue;

  static const Color criticalRed = Color(0xFFBA1A1A);
  static const Color criticalRedContainer = Color(0xFFFFDAD6);
  static const Color onCriticalRedContainer = Color(0xFF93000A);
  static const Color warningAmber = Color(0xFFF59E0B);
  static const Color warningAmberContainer = Color(0xFFFFEDC2);
  static const Color successGreen = Color(0xFF10B981);
  static const Color successGreenContainer = Color(0xFFC9F0E8);

  // Dark mode variants (same emerald family, contrast AA for text, AAA for dose text)
  static const Color primaryDark = Color(0xFF7CD8B8);
  static const Color onPrimaryDark = Color(0xFF002117);
  static const Color primaryContainerDark = Color(0xFF00513E);
  static const Color onPrimaryContainerDark = Color(0xFF98F4D3);

  static const Color secondaryDark = Color(0xFF4EDEA3);
  static const Color onSecondaryDark = Color(0xFF002113);
  static const Color secondaryContainerDark = Color(0xFF005236);
  static const Color onSecondaryContainerDark = Color(0xFF6FFBBE);

  static const Color tertiaryDark = Color(0xFF94CCFF);
  static const Color onTertiaryDark = Color(0xFF001D32);
  static const Color tertiaryContainerDark = Color(0xFF004B74);
  static const Color onTertiaryContainerDark = Color(0xFFCDE5FF);

  static const Color surfaceDark = Color(0xFF0B211B);
  static const Color onSurfaceDark = Color(0xFFE6F5EE);
  static const Color onSurfaceVariantDark = Color(0xFFBDC9C2);
  static const Color surfaceContainerLowestDark = Color(0xFF061713);
  static const Color surfaceContainerLowDark = Color(0xFF0F2721);
  static const Color surfaceContainerDark = Color(0xFF132E27);
  static const Color surfaceContainerHighDark = Color(0xFF1A3730);
  static const Color surfaceContainerHighestDark = Color(0xFF22423A);
  static const Color outlineDark = Color(0xFF6E7A74);
  static const Color outlineVariantDark = Color(0xFF2A453E);
  static const Color inverseSurfaceDark = Color(0xFFE6F5EE);
  static const Color inverseOnSurfaceDark = Color(0xFF0B211B);
  static const Color inversePrimaryDark = Color(0xFF005F49);

  // Dark mode error colors
  static const Color errorDark = Color(0xFFFFB4AB);
  static const Color onErrorDark = Color(0xFF690005);
  static const Color errorContainerDark = Color(0xFF93000A);
  static const Color onErrorContainerDark = Color(0xFFFFDAD6);

  // Spacing
  static const double space4 = 4;
  static const double space6 = 6;
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space16 = 16;
  static const double space18 = 18;
  static const double space20 = 20;
  static const double space24 = 24;
  static const double space32 = 32;

  // Radii
  static const double radiusSmall = 8;
  static const double radiusMedium = 16;
  static const double radiusLarge = 24;
  static const double radiusExtraLarge = 32;
  static const double radiusPill = 9999;

  // Accessibility Touch Target Minimum
  static const double minTouchTargetSize = 56;
  static const double secondaryTouchTargetSize = 52;

  // Card Borders & Shapes
  static final BorderRadius cardRadius = BorderRadius.circular(radiusLarge);
  static final BorderRadius heroCardRadius = BorderRadius.circular(28);
  static final BorderRadius pillRadius = BorderRadius.circular(radiusPill);
}
