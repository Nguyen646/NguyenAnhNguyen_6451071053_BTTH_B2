import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../../core/theme/theme.dart';
import 'widgets/logo_widget.dart';

class LogoScreen extends StatefulWidget {
  final VoidCallback onTimeout;

  const LogoScreen({
    super.key,
    required this.onTimeout,
  });

  @override
  State<LogoScreen> createState() => _LogoScreenState();
}

class _LogoScreenState extends State<LogoScreen> {
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _opacity = 1.0;
        });
      }
    });

    Timer(const Duration(milliseconds: 2500), () {
      if (mounted) {
        widget.onTimeout();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: JobspotTheme.primaryDark,
      body: Center(
        child: AnimatedOpacity(
          opacity: _opacity,
          duration: const Duration(milliseconds: 1000),
          curve: Curves.easeInOut,
          child: const JobspotLogo(),
        ),
      ),
    );
  }
}
