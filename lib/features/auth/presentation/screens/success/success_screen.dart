import 'package:flutter/material.dart';
import '../../../../../../core/theme/theme.dart';
import '../../../../../../core/widgets/primary_button.dart';
import 'widgets/success_illustration.dart';

class SuccessScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBackToLogin;

  const SuccessScreen({
    super.key,
    required this.onContinue,
    required this.onBackToLogin,
  });

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
  bool _isContinueLoading = false;

  void _handleContinue() {
    setState(() {
      _isContinueLoading = true;
    });
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          _isContinueLoading = false;
        });
        widget.onContinue();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Successfully',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    color: JobspotTheme.textDark,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 12),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    'Your password has been updated, please change your password regularly to avoid this happening',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: JobspotTheme.textLight,
                      fontWeight: FontWeight.w500,
                      height: 1.6,
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                const Center(
                  child: SuccessIllustration(),
                ),
                const SizedBox(height: 40),

                // CTA Buttons
                JobspotButton(
                  text: 'Continue',
                  isLoading: _isContinueLoading,
                  onPressed: _handleContinue,
                ),
                const SizedBox(height: 16),
                JobspotSecondaryButton(
                  text: 'Back to Login',
                  onPressed: widget.onBackToLogin,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
