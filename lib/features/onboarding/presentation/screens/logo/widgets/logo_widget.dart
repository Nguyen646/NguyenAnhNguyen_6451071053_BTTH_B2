import 'package:flutter/material.dart';

class JobspotLogo extends StatelessWidget {
  final double size;
  final Color backgroundColor;
  final Color faceColor;
  final bool showText;
  final Color textColor;

  const JobspotLogo({
    super.key,
    this.size = 74,
    this.backgroundColor = Colors.white,
    this.faceColor = const Color(0xFF0D0140),
    this.showText = true,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(size * 0.28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 16,
                offset: const Offset(0, 8),
              )
            ],
          ),
          child: Center(
            child: SizedBox(
              width: size * 0.5,
              height: size * 0.5,
              child: Stack(
                children: [
                  // Eyes
                  Positioned(
                    top: size * 0.12,
                    left: size * 0.08,
                    child: Container(
                      width: size * 0.08,
                      height: size * 0.08,
                      decoration: BoxDecoration(
                        color: faceColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Positioned(
                    top: size * 0.12,
                    right: size * 0.08,
                    child: Container(
                      width: size * 0.08,
                      height: size * 0.08,
                      decoration: BoxDecoration(
                        color: faceColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  // Smile
                  Positioned(
                    bottom: size * 0.06,
                    left: size * 0.12,
                    right: size * 0.12,
                    child: CustomPaint(
                      size: Size(size * 0.26, size * 0.14),
                      painter: SmilePainter(color: faceColor),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (showText) ...[
          const SizedBox(height: 16),
          Text(
            'Jobspot',
            style: TextStyle(
              fontSize: size * 0.32,
              fontWeight: FontWeight.w800,
              color: textColor,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ],
    );
  }
}

class SmilePainter extends CustomPainter {
  final Color color;

  SmilePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.16
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(0, size.height * 0.2)
      ..quadraticBezierTo(
        size.width / 2,
        size.height * 1.2,
        size.width,
        size.height * 0.2,
      );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant SmilePainter oldDelegate) => 
      oldDelegate.color != color;
}
