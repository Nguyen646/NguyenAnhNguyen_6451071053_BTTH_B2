import 'package:flutter/material.dart';
import '../../../../../../core/theme/theme.dart';

class SplashIllustration extends StatefulWidget {
  const SplashIllustration({super.key});

  @override
  State<SplashIllustration> createState() => _SplashIllustrationState();
}

class _SplashIllustrationState extends State<SplashIllustration>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _yAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _yAnimation = Tween<double>(begin: 0, end: -12).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _yAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _yAnimation.value),
          child: SizedBox(
            width: 280,
            height: 280,
            child: CustomPaint(
              painter: OnboardingPainter(),
            ),
          ),
        );
      },
    );
  }
}

class OnboardingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    // 1. Draw Peach Blob Background
    final blobPaint = Paint()
      ..color = const Color(0xFFFDF0E2)
      ..style = PaintingStyle.fill;
    
    final blobPath = Path()
      ..moveTo(w * 0.2, h * 0.4)
      ..cubicTo(w * 0.05, h * 0.25, w * 0.3, h * 0.05, w * 0.6, h * 0.1)
      ..cubicTo(w * 0.85, h * 0.15, w * 0.95, h * 0.4, w * 0.8, h * 0.65)
      ..cubicTo(w * 0.65, h * 0.9, w * 0.35, h * 0.95, w * 0.15, h * 0.75)
      ..cubicTo(w * 0.05, h * 0.65, w * 0.35, h * 0.55, w * 0.2, h * 0.4)
      ..close();
    canvas.drawPath(blobPath, blobPaint);

    // 2. Draw Phone Frame Mockup
    final phonePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final phoneBorderPaint = Paint()
      ..color = JobspotTheme.primaryDark
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5;
    
    final phoneRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.3, h * 0.18, w * 0.38, h * 0.56),
      const Radius.circular(18),
    );
    canvas.drawRRect(phoneRect, phonePaint);
    canvas.drawRRect(phoneRect, phoneBorderPaint);

    // Draw Phone Inner Details
    final detailPaint = Paint()
      ..color = JobspotTheme.primaryDark.withOpacity(0.1)
      ..style = PaintingStyle.fill;
    
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.44, h * 0.2, w * 0.1, h * 0.012),
        const Radius.circular(3),
      ),
      Paint()..color = JobspotTheme.primaryDark,
    );

    for (int i = 0; i < 4; i++) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.35, h * 0.28 + (i * 20), w * 0.28, h * 0.014),
          const Radius.circular(2),
        ),
        detailPaint,
      );
    }
    
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.35, h * 0.24, w * 0.14, h * 0.02),
        const Radius.circular(2),
      ),
      Paint()..color = JobspotTheme.primaryDark,
    );

    // 3. Draw Character
    final charPaint = Paint()..style = PaintingStyle.fill;
    
    charPaint.color = JobspotTheme.textLight;
    canvas.drawRect(Rect.fromLTWH(w * 0.68, h * 0.6, w * 0.025, h * 0.15), charPaint);
    canvas.drawRect(Rect.fromLTWH(w * 0.74, h * 0.6, w * 0.025, h * 0.15), charPaint);
    
    charPaint.color = JobspotTheme.primaryDark;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.68, h * 0.74, w * 0.04, h * 0.025),
        const Radius.circular(3),
      ),
      charPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.74, h * 0.74, w * 0.04, h * 0.025),
        const Radius.circular(3),
      ),
      charPaint,
    );

    charPaint.color = JobspotTheme.primaryDark;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.64, h * 0.42, w * 0.16, h * 0.18),
        const Radius.circular(6),
      ),
      charPaint,
    );

    charPaint.color = const Color(0xFFFFD1B3);
    canvas.drawCircle(Offset(w * 0.72, h * 0.36), w * 0.045, charPaint);

    charPaint.color = JobspotTheme.textDark;
    canvas.drawArc(
      Rect.fromCircle(center: Offset(w * 0.72, h * 0.35), radius: w * 0.048),
      3.14,
      3.14,
      true,
      charPaint,
    );

    charPaint.color = const Color(0xFFFFD1B3);
    final armPath = Path()
      ..moveTo(w * 0.66, h * 0.45)
      ..lineTo(w * 0.54, h * 0.4)
      ..lineTo(w * 0.54, h * 0.43)
      ..lineTo(w * 0.66, h * 0.48)
      ..close();
    canvas.drawPath(armPath, charPaint);

    // 4. Draw Search Magnifying Glass
    final magnifyPaint = Paint()
      ..color = JobspotTheme.primaryAccent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5;
    
    canvas.drawCircle(Offset(w * 0.32, h * 0.28), w * 0.04, magnifyPaint);
    
    canvas.drawLine(
      Offset(w * 0.35, h * 0.31),
      Offset(w * 0.39, h * 0.35),
      magnifyPaint,
    );
  }

  @override
  bool shouldRepaint(covariant OnboardingPainter oldDelegate) => false;
}
