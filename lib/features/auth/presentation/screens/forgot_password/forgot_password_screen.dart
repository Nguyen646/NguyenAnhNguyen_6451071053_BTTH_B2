import 'package:flutter/material.dart';
import '../../../../../../core/theme/theme.dart';
import '../../../../../../core/widgets/custom_text_field.dart';
import '../../../../../../core/widgets/primary_button.dart';
import '../../../../../../core/di/dependency_injection.dart';
import 'widgets/forgot_password_illustration.dart';

class ForgotPasswordScreen extends StatefulWidget {
  final VoidCallback onBackToLogin;
  final VoidCallback onResetSuccess;

  const ForgotPasswordScreen({
    super.key,
    required this.onBackToLogin,
    required this.onResetSuccess,
  });

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController(text: 'brandonelouis@gmail.com');

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _handleReset() async {
    final email = _emailController.text.trim();

    if (email.isEmpty) {
      _showSnackbar('Please enter your email', Colors.red);
      return;
    }

    final authController = DependencyInjection.authController;
    final success = await authController.resetPassword(email);

    if (!mounted) return;

    if (success) {
      widget.onResetSuccess();
    } else {
      _showSnackbar(
        authController.errorMessage ?? 'Password reset failed. Please try again.',
        Colors.red,
      );
    }
  }

  void _showSnackbar(String message, Color color) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authController = DependencyInjection.authController;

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
                  'Forgot Password?',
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
                    'To reset your password, please enter your email or mobile number that can be authenticated',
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
                  child: ForgotPasswordIllustration(),
                ),
                const SizedBox(height: 40),

                // Form Email input
                JobspotTextField(
                  label: 'Email',
                  controller: _emailController,
                  placeholder: 'Enter your recovery email',
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 36),

                // Button Reset
                ListenableBuilder(
                  listenable: authController,
                  builder: (context, child) {
                    return JobspotButton(
                      text: 'Reset Password',
                      isLoading: authController.isLoading,
                      onPressed: _handleReset,
                    );
                  },
                ),
                const SizedBox(height: 16),

                // Button back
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
