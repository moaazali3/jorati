import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medication_reminder/app/design_tokens.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final AnimationController _loadingRingController;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeIn,
    );
    _scaleAnimation = Tween<double>(begin: 0.9, end: 1).animate(
      CurvedAnimation(parent: _entranceController, curve: Curves.easeOutCubic),
    );

    _loadingRingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat();

    unawaited(_entranceController.forward());
    unawaited(_navigateNext());
  }

  Future<void> _navigateNext() async {
    // Elegant loading cycle for the animated brand loader
    await Future<void>.delayed(const Duration(milliseconds: 1400));
    if (!mounted) return;

    final prefs = await SharedPreferences.getInstance();
    final onboardingCompleted = prefs.getBool('onboarding_completed') ?? false;
    final userRole = prefs.getString('app_user_role');

    if (!mounted) return;
    if (onboardingCompleted) {
      context.go(userRole == 'caregiver' ? '/caregivers' : '/home');
    } else {
      context.go('/onboarding');
    }
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _loadingRingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final backgroundColor =
        isDark ? colors.surface : AppDesignTokens.surfaceCream;
    final primaryColor = colors.primary;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: SizedBox.expand(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(height: 48),
                  // Centered Branding with Living Logo Loader
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // The animated loading logo - completely transparent, no white background
                      JoratiLoadingLogo(
                        animation: _loadingRingController,
                        isDark: isDark,
                      ),
                      const SizedBox(height: 22),
                      Text(
                        l10n?.appTitle ?? 'جرعتي',
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: colors.primary,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Jor'ati • MedReminder",
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colors.onSurfaceVariant,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'رفيقك اليومي لتنظيم الأدوية والرعاية الصحية',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),

                  // Bottom Security Reassurance
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.shield_outlined,
                          size: 16,
                          color: primaryColor,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            l10n?.localDataSecure ?? 'البيانات محفوظة على هذا الجهاز بأمان',
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: colors.outline,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A custom animated widget that brings the Jorati brand logo to life as
/// a loading ring that smoothly spins around the central capsule pill.
/// Completely transparent without any background artifacts or boxes.
class JoratiLoadingLogo extends StatelessWidget {
  const JoratiLoadingLogo({
    required this.animation,
    super.key,
    this.size = 110,
    this.isDark = false,
  });

  final Animation<double> animation;
  final double size;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return CustomPaint(
          size: Size(size, size),
          painter: _JoratiLogoPainter(
            progress: animation.value,
            isDark: isDark,
          ),
        );
      },
    );
  }
}

class _JoratiLogoPainter extends CustomPainter {
  _JoratiLogoPainter({
    required this.progress,
    required this.isDark,
  });

  final double progress;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 360.0;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = 110.0 * s;
    final strokeWidth = 24.0 * s;

    // Track circle (background ring)
    final trackColor = isDark
        ? AppDesignTokens.primaryContainerDark.withValues(alpha: 0.5)
        : AppDesignTokens.primaryFixed.withValues(alpha: 0.5);
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, trackPaint);

    // Dynamic loading arc rotating smoothly around the ring
    final arcColor = isDark
        ? AppDesignTokens.primaryDark
        : AppDesignTokens.primary;
    final arcPaint = Paint()
      ..color = arcColor
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = strokeWidth;

    final rotationAngle = progress * 2 * math.pi;
    final startAngle = -math.pi / 2 + rotationAngle;
    // 270 degrees arc (approx 75% coverage matching the brand logo)
    const sweepAngle = 1.5 * math.pi;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      arcPaint,
    );

    // Center capsule pill (rotated -45 degrees)
    // Synchronized subtle breathing scale
    final pillBreath = 1.0 + 0.025 * math.sin(progress * 2 * math.pi);

    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..rotate(-math.pi / 4)
      ..scale(pillBreath, pillBreath);

    final primaryHalfPaint = Paint()
      ..color = arcColor
      ..style = PaintingStyle.fill;
    final secondaryHalfPaint = Paint()
      ..color = isDark ? AppDesignTokens.secondaryDark : AppDesignTokens.primaryFixed
      ..style = PaintingStyle.fill;

    final capRadius = Radius.circular(24.0 * s);
    final gap = 0.8 * s;

    // Left primary emerald half of pill
    final leftRect = Rect.fromLTRB(-60.0 * s, -24.0 * s, -gap, 24.0 * s);
    final leftRRect = RRect.fromRectAndCorners(
      leftRect,
      topLeft: capRadius,
      bottomLeft: capRadius,
    );
    canvas.drawRRect(leftRRect, primaryHalfPaint);

    // Right secondary emerald half of pill
    final rightRect = Rect.fromLTRB(gap, -24.0 * s, 60.0 * s, 24.0 * s);
    final rightRRect = RRect.fromRectAndCorners(
      rightRect,
      topRight: capRadius,
      bottomRight: capRadius,
    );
    canvas
      ..drawRRect(rightRRect, secondaryHalfPaint)
      ..restore();
  }

  @override
  bool shouldRepaint(covariant _JoratiLogoPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.isDark != isDark;
  }
}
