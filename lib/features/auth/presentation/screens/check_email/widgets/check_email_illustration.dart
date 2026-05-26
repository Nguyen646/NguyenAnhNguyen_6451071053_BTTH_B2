import 'package:flutter/material.dart';
import '../../../../../../core/theme/theme.dart';

class CheckEmailIllustration extends StatefulWidget {
  const CheckEmailIllustration({super.key});

  @override
  State<CheckEmailIllustration> createState() => _CheckEmailIllustrationState();
}

class _CheckEmailIllustrationState extends State<CheckEmailIllustration>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _floatAnimation = Tween<double>(begin: -6, end: 6).animate(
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
      animation: _floatAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatAnimation.value),
          child: SizedBox(
            width: 200,
            height: 200,
            child: CustomPaint(
              painter: EmailIllustrationPainter(),
            ),
          ),
        );
      },
    );
  }
}

class EmailIllustrationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    // 1. Draw organic soft yellow/peach background blob
    final blobPaint = Paint()
      ..color = const Color(0xFFFFF7E6)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.45, h * 0.5), w * 0.38, blobPaint);

    // 2. Draw Envelope
    final envPaint = Paint()
      ..color = const Color(0xFFFCA34D)
      ..style = PaintingStyle.fill;

    final envPath = Path()
      ..moveTo(w * 0.2, h * 0.42)
      ..lineTo(w * 0.65, h * 0.42)
      ..lineTo(w * 0.65, h * 0.72)
      ..lineTo(w * 0.2, h * 0.72)
      ..close();
    canvas.drawPath(envPath, envPaint);

    // 3. Draw Paper Document sliding out of envelope
    final docPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final docBorderPaint = Paint()
      ..color = JobspotTheme.primaryDark
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    final docPath = Path()
      ..moveTo(w * 0.26, h * 0.28)
      ..lineTo(w * 0.58, h * 0.28)
      ..lineTo(w * 0.58, h * 0.55)
      ..lineTo(w * 0.26, h * 0.55)
      ..close();
    canvas.drawPath(docPath, docPaint);
    canvas.drawPath(docPath, docBorderPaint);

    // Text Lines on the document
    final docTextPaint = Paint()
      ..color = JobspotTheme.primaryDark.withOpacity(0.15)
      ..style = PaintingStyle.fill;
    canvas.drawRect(Rect.fromLTWH(w * 0.32, h * 0.34, w * 0.2, h * 0.016), docTextPaint);
    canvas.drawRect(Rect.fromLTWH(w * 0.32, h * 0.38, w * 0.2, h * 0.016), docTextPaint);
    canvas.drawRect(Rect.fromLTWH(w * 0.32, h * 0.42, w * 0.14, h * 0.016), docTextPaint);

    // Mini Gold Check badge on document
    final badgePaint = Paint()
      ..color = JobspotTheme.primaryAccent
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.42, h * 0.48), 6, badgePaint);

    // 4. Envelope Flap
    final coverPaint = Paint()
      ..color = const Color(0xFFFFB766)
      ..style = PaintingStyle.fill;
    final coverBorder = Paint()
      ..color = JobspotTheme.primaryDark
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    final flapPath = Path()
      ..moveTo(w * 0.2, h * 0.42)
      ..lineTo(w * 0.425, h * 0.56)
      ..lineTo(w * 0.65, h * 0.42)
      ..lineTo(w * 0.65, h * 0.72)
      ..lineTo(w * 0.2, h * 0.72)
      ..close();
    canvas.drawPath(flapPath, coverPaint);
    canvas.drawPath(flapPath, coverBorder);

    canvas.drawLine(Offset(w * 0.2, h * 0.72), Offset(w * 0.425, h * 0.56), coverBorder);
    canvas.drawLine(Offset(w * 0.65, h * 0.72), Offset(w * 0.425, h * 0.56), coverBorder);

    // 5. Standing character next to envelope
    final charPaint = Paint()
      ..color = JobspotTheme.primaryDark
      ..style = PaintingStyle.fill;

    // Head
    canvas.drawCircle(Offset(w * 0.74, h * 0.46), 9, charPaint);

    // Body
    final charBody = Path()
      ..moveTo(w * 0.68, h * 0.56)
      ..lineTo(w * 0.8, h * 0.56)
      ..lineTo(w * 0.82, h * 0.82)
      ..lineTo(w * 0.76, h * 0.82)
      ..lineTo(w * 0.74, h * 0.7)
      ..lineTo(w * 0.72, h * 0.82)
      ..lineTo(w * 0.66, h * 0.82)
      ..close();
    canvas.drawPath(charBody, charPaint);

    // Arm gesturing to email
    canvas.drawLine(
      Offset(w * 0.7, h * 0.58),
      Offset(w * 0.6, h * 0.54),
      Paint()
        ..color = JobspotTheme.primaryDark
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant EmailIllustrationPainter oldDelegate) => false;
}
