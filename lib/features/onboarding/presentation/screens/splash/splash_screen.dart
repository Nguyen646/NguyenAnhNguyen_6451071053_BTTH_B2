import 'package:flutter/material.dart';
import '../../../../../core/theme/theme.dart';
import 'widgets/splash_illustration.dart';

class SplashScreen extends StatelessWidget {
  final VoidCallback onNext;

  const SplashScreen({
    super.key,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: Text(
                  'Jobspot',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: JobspotTheme.textDark,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              const SizedBox(height: 36),
              const Center(
                child: SplashIllustration(),
              ),
              const SizedBox(height: 48),
              RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.w800,
                    color: JobspotTheme.textDark,
                    height: 1.15,
                  ),
                  children: [
                    TextSpan(text: 'Find Your\n'),
                    TextSpan(
                      text: 'Dream Job\n',
                      style: TextStyle(
                        color: JobspotTheme.primaryAccent,
                        decoration: TextDecoration.underline,
                        decorationColor: JobspotTheme.primaryAccent,
                        decorationThickness: 2,
                      ),
                    ),
                    TextSpan(text: 'Here!'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Explore all the most exciting job roles based on your interest and study major',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: JobspotTheme.textLight,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 40),
              Align(
                alignment: Alignment.bottomRight,
                child: GestureDetector(
                  onTap: onNext,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: JobspotTheme.primaryDark,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: JobspotTheme.primaryDark.withOpacity(0.25),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
