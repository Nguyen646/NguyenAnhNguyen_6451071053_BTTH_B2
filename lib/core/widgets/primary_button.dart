import 'package:flutter/material.dart';
import '../theme/theme.dart';

class JobspotButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;

  const JobspotButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  State<JobspotButton> createState() => _JobspotButtonState();
}

class _JobspotButtonState extends State<JobspotButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.96).animate(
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
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onPressed();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            color: JobspotTheme.primaryDark,
            borderRadius: BorderRadius.circular(10),
            boxShadow: JobspotTheme.buttonShadow,
          ),
          child: Center(
            child: widget.isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.5,
                    ),
                  )
                : Text(
                    widget.text.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.8,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

class JobspotSecondaryButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;

  const JobspotSecondaryButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  State<JobspotSecondaryButton> createState() => _JobspotSecondaryButtonState();
}

class _JobspotSecondaryButtonState extends State<JobspotSecondaryButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.96).animate(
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
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onPressed();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            color: JobspotTheme.buttonLightBg,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              widget.text.toUpperCase(),
              style: const TextStyle(
                color: JobspotTheme.buttonLightText,
                fontSize: 14,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class JobspotGoogleButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLightPurpleBg;

  const JobspotGoogleButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLightPurpleBg = false,
  });

  @override
  State<JobspotGoogleButton> createState() => _JobspotGoogleButtonState();
}

class _JobspotGoogleButtonState extends State<JobspotGoogleButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.96).animate(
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
    final bgColor = widget.isLightPurpleBg 
        ? JobspotTheme.buttonLightBg 
        : const Color(0xFFECEFF1);
    final textColor = widget.isLightPurpleBg
        ? JobspotTheme.buttonLightText
        : JobspotTheme.textDark;

    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onPressed();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomPaint(
                size: const Size(20, 20),
                painter: GoogleLogoPainter(backgroundColor: bgColor),
              ),
              const SizedBox(width: 12),
              Text(
                widget.text.toUpperCase(),
                style: TextStyle(
                  color: textColor,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class GoogleLogoPainter extends CustomPainter {
  final Color backgroundColor;

  GoogleLogoPainter({required this.backgroundColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final double w = size.width;
    final double h = size.height;
    final double r = w / 2;

    paint.color = const Color(0xFFEA4335);
    canvas.drawArc(
      Rect.fromLTWH(0, 0, w, h),
      3.14 * 0.75,
      3.14 * 0.5,
      true,
      paint,
    );

    paint.color = const Color(0xFFFBBC05);
    canvas.drawArc(
      Rect.fromLTWH(0, 0, w, h),
      3.14 * 1.25,
      3.14 * 0.5,
      true,
      paint,
    );

    paint.color = const Color(0xFF34A853);
    canvas.drawArc(
      Rect.fromLTWH(0, 0, w, h),
      3.14 * 1.75,
      3.14 * 0.5,
      true,
      paint,
    );

    paint.color = const Color(0xFF4285F4);
    canvas.drawArc(
      Rect.fromLTWH(0, 0, w, h),
      -3.14 * 0.25,
      3.14 * 0.5,
      true,
      paint,
    );

    canvas.drawRect(
      Rect.fromLTRB(r, r - (h * 0.1), w * 0.95, r + (h * 0.1)),
      paint,
    );

    paint.color = backgroundColor;
    canvas.drawCircle(Offset(r, r), r * 0.6, paint);
  }

  @override
  bool shouldRepaint(covariant GoogleLogoPainter oldDelegate) => 
      oldDelegate.backgroundColor != backgroundColor;
}
