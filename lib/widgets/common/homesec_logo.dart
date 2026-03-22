import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

/// HomeSec shield logo with optional animation.
/// Uses a CustomPainter for the shield + camera aperture design.
/// Usage: HomesecLogo(size: 120, animated: true)
class HomesecLogo extends StatefulWidget {
  final double size;
  final bool animated;

  const HomesecLogo({
    super.key,
    this.size = 100,
    this.animated = false,
  });

  @override
  State<HomesecLogo> createState() => _HomesecLogoState();
}

class _HomesecLogoState extends State<HomesecLogo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _scaleAnim = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    if (widget.animated) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final logo = SizedBox(
      width: widget.size,
      height: widget.size,
      child: CustomPaint(
        painter: _ShieldLogoPainter(),
      ),
    );

    if (!widget.animated) return logo;

    return FadeTransition(
      opacity: _fadeAnim,
      child: ScaleTransition(
        scale: _scaleAnim,
        child: logo,
      ),
    );
  }
}

class _ShieldLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final cy = h / 2;

    // ── Shield Outline ──────────────────────────────────
    final shieldPaint = Paint()
      ..color = AppColors.accentTeal
      ..style = PaintingStyle.fill;

    final shieldPath = Path();
    shieldPath.moveTo(cx, h * 0.05);
    shieldPath.lineTo(w * 0.9, h * 0.2);
    shieldPath.quadraticBezierTo(w * 0.95, h * 0.5, cx, h * 0.97);
    shieldPath.quadraticBezierTo(w * 0.05, h * 0.5, w * 0.1, h * 0.2);
    shieldPath.close();
    canvas.drawPath(shieldPath, shieldPaint);

    // ── Inner Dark Shield ───────────────────────────────
    final innerPaint = Paint()
      ..color = AppColors.primaryDark
      ..style = PaintingStyle.fill;

    final innerPath = Path();
    innerPath.moveTo(cx, h * 0.12);
    innerPath.lineTo(w * 0.85, h * 0.25);
    innerPath.quadraticBezierTo(
        w * 0.88, h * 0.52, cx, h * 0.88);
    innerPath.quadraticBezierTo(
        w * 0.12, h * 0.52, w * 0.15, h * 0.25);
    innerPath.close();
    canvas.drawPath(innerPath, innerPaint);

    // ── Camera Aperture (6-blade) ───────────────────────
    final bladePaint = Paint()
      ..color = AppColors.accentTeal
      ..style = PaintingStyle.fill;

    const bladeCount = 6;
    final bladeRadius = w * 0.22;
    final bladeWidth = w * 0.12;
    final apertureCy = cy * 1.05;

    for (int i = 0; i < bladeCount; i++) {
      canvas.save();
      canvas.translate(cx, apertureCy);
      canvas.rotate((i * 2 * 3.14159265) / bladeCount);
      final rect = Rect.fromCenter(
        center: Offset(0, -bladeRadius * 0.5),
        width: bladeWidth,
        height: bladeRadius,
      );
      final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(8));
      canvas.drawRRect(rrect, bladePaint);
      canvas.restore();
    }

    // ── Center Lens ─────────────────────────────────────
    final lensPaint = Paint()
      ..color = AppColors.primaryDark
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, apertureCy), w * 0.09, lensPaint);

    final lensHighlight = Paint()
      ..color = AppColors.accentTeal
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, apertureCy), w * 0.04, lensHighlight);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
