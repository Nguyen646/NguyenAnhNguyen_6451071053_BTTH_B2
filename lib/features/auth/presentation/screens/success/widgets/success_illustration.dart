import 'package:flutter/material.dart';
import '../../../../../../core/theme/theme.dart';

class SuccessIllustration extends StatefulWidget {
  const SuccessIllustration({super.key});

  @override
  State<SuccessIllustration> createState() => _SuccessIllustrationState();
}

class _SuccessIllustrationState extends State<SuccessIllustration>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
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
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: SizedBox(
            width: 200,
            height: 200,
            child: CustomPaint(
              painter: SuccessIllustrationPainter(),
            ),
          ),
        );
      },
    );
  }
}

class SuccessIllustrationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    // 1. Organic peach backing shape
    final blobPaint = Paint()
      ..color = const Color(0xFFFFF1E6)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.45, h * 0.5), w * 0.36, blobPaint);

    // 2. Success Card box
    final cardPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final cardBorder = Paint()
      ..color = JobspotTheme.primaryDark
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    final cardRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.22, h * 0.34, w * 0.42, h * 0.36),
      const Radius.circular(12),
    );
    canvas.drawRRect(cardRect, cardPaint);
    canvas.drawRRect(cardRect, cardBorder);

    // Card Details - Golden checklist
    final badgePaint = Paint()
      ..color = JobspotTheme.primaryAccent
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(Offset(w * 0.43, h * 0.52), 22, badgePaint);

    final checkPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0
      ..strokeCap = StrokeCap.round;
    
    canvas.drawLine(Offset(w * 0.38, h * 0.52), Offset(w * 0.41, h * 0.55), checkPaint);
    canvas.drawLine(Offset(w * 0.41, h * 0.55), Offset(w * 0.47, h * 0.48), checkPaint);

    // 3. Standing character celebrating success
    final charPaint = Paint()
      ..color = JobspotTheme.primaryDark
      ..style = PaintingStyle.fill;

    // Head
    canvas.drawCircle(Offset(w * 0.74, h * 0.42), 8, charPaint);

    // Body
    final bodyPath = Path()
      ..moveTo(w * 0.68, h * 0.52)
      ..lineTo(w * 0.8, h * 0.52)
      ..lineTo(w * 0.82, h * 0.78)
      ..lineTo(w * 0.76, h * 0.78)
      ..lineTo(w * 0.74, h * 0.66)
      ..lineTo(w * 0.72, h * 0.78)
      ..lineTo(w * 0.66, h * 0.78)
      ..close();
    canvas.drawPath(bodyPath, charPaint);

    // Raised Victory arm
    canvas.drawLine(
      Offset(w * 0.8, h * 0.54),
      Offset(w * 0.86, h * 0.42),
      Paint()
        ..color = JobspotTheme.primaryDark
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant SuccessIllustrationPainter oldDelegate) => false;
}
