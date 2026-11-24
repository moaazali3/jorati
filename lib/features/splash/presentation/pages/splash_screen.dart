import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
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

    if (!mounted) return;
    if (onboardingCompleted) {
      context.go('/home');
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor =
        isDark ? const Color(0xFF131B2E) : const Color(0xFFECFDF5);
    final primaryColor =
        isDark ? const Color(0xFF6FFBBE) : const Color(0xFF0F766E);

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
                        'جرعتي',
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w900,
                          color: isDark ? Colors.white : const Color(0xFF0F766E),
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Jor'ati • MedReminder",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? const Color(0xFF94A3B8)
                              : const Color(0xFF0D7A5F),
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'رفيقك اليومي لتنظيم الأدوية والرعاية الصحية',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: isDark
                              ? const Color(0xFFCBD5E1)
                              : const Color(0xFF3E4944),
                        ),
                      ),
                    ],
                  ),

                  // Bottom Security Reassurance
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.shield_outlined,
                          size: 16,
                          color: primaryColor,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'البيانات محفوظة على هذا الجهاز بأمان 🔒',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? const Color(0xFF94A3B8)
                                : const Color(0xFF6E7A74),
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
        ? const Color(0xFF134E48).withValues(alpha: 0.5)
        : const Color(0xFFA7F3D0);
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, trackPaint);

    // Dynamic loading arc rotating smoothly around the ring
    final arcColor = isDark
        ? const Color(0xFF6FFBBE)
        : const Color(0xFF0F766E);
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

    final tealPaint = Paint()
      ..color = arcColor
      ..style = PaintingStyle.fill;
    final amberPaint = Paint()
      ..color = const Color(0xFFF59E0B)
      ..style = PaintingStyle.fill;

    final capRadius = Radius.circular(24.0 * s);
    final gap = 0.8 * s;

    // Left teal half of pill
    final leftRect = Rect.fromLTRB(-60.0 * s, -24.0 * s, -gap, 24.0 * s);
    final leftRRect = RRect.fromRectAndCorners(
      leftRect,
      topLeft: capRadius,
      bottomLeft: capRadius,
    );
    canvas.drawRRect(leftRRect, tealPaint);

    // Right amber half of pill
    final rightRect = Rect.fromLTRB(gap, -24.0 * s, 60.0 * s, 24.0 * s);
    final rightRRect = RRect.fromRectAndCorners(
      rightRect,
      topRight: capRadius,
      bottomRight: capRadius,
    );
    canvas
      ..drawRRect(rightRRect, amberPaint)
      ..restore();
  }

  @override
  bool shouldRepaint(covariant _JoratiLogoPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.isDark != isDark;
  }
}
