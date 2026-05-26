import 'package:flutter/material.dart';
import '../../../../../../core/theme/theme.dart';
import '../../../../../../core/widgets/primary_button.dart';
import 'widgets/check_email_illustration.dart';

class CheckEmailScreen extends StatefulWidget {
  final VoidCallback onBackToLogin;
  final VoidCallback onOpenEmail;
  final VoidCallback onResendEmail;

  const CheckEmailScreen({
    super.key,
    required this.onBackToLogin,
    required this.onOpenEmail,
    required this.onResendEmail,
  });

  @override
  State<CheckEmailScreen> createState() => _CheckEmailScreenState();
}

class _CheckEmailScreenState extends State<CheckEmailScreen> {
  bool _isOpenLoading = false;

  void _handleOpenEmail() {
    setState(() {
      _isOpenLoading = true;
    });
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          _isOpenLoading = false;
        });
        widget.onOpenEmail();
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
                  'Check Your Email',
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
                    'We have sent the reset password to the email address brandonelouis@gmail.com',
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
                  child: CheckEmailIllustration(),
                ),
                const SizedBox(height: 40),

                // Action Buttons
                JobspotButton(
                  text: 'Open Your Email',
                  isLoading: _isOpenLoading,
                  onPressed: _handleOpenEmail,
                ),
                const SizedBox(height: 16),
                JobspotSecondaryButton(
                  text: 'Back to Login',
                  onPressed: widget.onBackToLogin,
                ),
                const SizedBox(height: 32),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'You have not received the email? ',
                      style: TextStyle(
                        fontSize: 12,
                        color: JobspotTheme.textLight,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    GestureDetector(
                      onTap: widget.onResendEmail,
                      child: const Text(
                        'Resend',
                        style: TextStyle(
                          fontSize: 12,
                          color: JobspotTheme.primaryAccent,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
