import 'package:flutter/material.dart';
import '../../../../../../core/theme/theme.dart';

class ForgotPasswordIllustration extends StatefulWidget {
  const ForgotPasswordIllustration({super.key});

  @override
  State<ForgotPasswordIllustration> createState() =>
      _ForgotPasswordIllustrationState();
}

class _ForgotPasswordIllustrationState extends State<ForgotPasswordIllustration>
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
    _scaleAnimation = Tween<double>(begin: 0.96, end: 1.04).animate(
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
              painter: ForgotPainter(),
            ),
          ),
        );
      },
    );
  }
}

class ForgotPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double r = w / 2;

    // 1. Draw central deep indigo circle backdrop
    final circlePaint = Paint()
      ..color = JobspotTheme.primaryDark
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(r, r), r * 0.72, circlePaint);

    // 2. Draw golden key inside the circle
    final keyPaint = Paint()
      ..color = JobspotTheme.primaryAccent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round;

    // Key ring
    canvas.drawCircle(Offset(r - 28, r), 16, keyPaint);
    
    // Key shaft
    canvas.drawLine(Offset(r - 12, r), Offset(r + 32, r), keyPaint);

    // Key teeth
    canvas.drawLine(Offset(r + 20, r), Offset(r + 20, r + 12), keyPaint);
    canvas.drawLine(Offset(r + 28, r), Offset(r + 28, r + 12), keyPaint);

    // 3. Draw a decorative lock question badge
    final badgePaint = Paint()
      ..color = JobspotTheme.primaryAccent
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(Offset(r - 20, r - 45), 15, badgePaint);

    // Draw question mark on the badge
    final textPainter = TextPainter(
      text: const TextSpan(
        text: '?',
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(r - 25, r - 55),
    );

    // 4. Draw character silhouette standing next to lock
    final charPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    // Head
    canvas.drawCircle(Offset(r + 48, r + 12), 8, charPaint);
    
    // Body
    final charPath = Path()
      ..moveTo(r + 42, r + 24)
      ..lineTo(r + 54, r + 24)
      ..lineTo(r + 58, r + 56)
      ..lineTo(r + 52, r + 56)
      ..lineTo(r + 48, r + 42)
      ..lineTo(r + 44, r + 56)
      ..lineTo(r + 38, r + 56)
      ..close();
    canvas.drawPath(charPath, charPaint);

    // Tiny arm pointing to lock keyhole
    canvas.drawLine(
      Offset(r + 42, r + 28),
      Offset(r + 30, r + 22),
      Paint()
        ..color = Colors.white
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant ForgotPainter oldDelegate) => false;
}
