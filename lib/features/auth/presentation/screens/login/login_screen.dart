import 'package:flutter/material.dart';
import '../../../../../../core/theme/theme.dart';
import '../../../../../../core/widgets/custom_text_field.dart';
import '../../../../../../core/widgets/primary_button.dart';
import '../../../../../../core/di/dependency_injection.dart';
import 'widgets/login_header.dart';

class LoginScreen extends StatefulWidget {
  final VoidCallback onForgotPassword;
  final VoidCallback onSignUp;
  final VoidCallback onLoginSuccess;

  const LoginScreen({
    super.key,
    required this.onForgotPassword,
    required this.onSignUp,
    required this.onLoginSuccess,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController(text: 'brandonelouis@gmail.com');
  final _passwordController = TextEditingController(text: '123456');
  bool _rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      _showSnackbar('Please enter email and password', Colors.red);
      return;
    }

    final authController = DependencyInjection.authController;
    final success = await authController.login(email, password);

    if (!mounted) return;

    if (success) {
      widget.onLoginSuccess();
    } else {
      _showSnackbar(
        authController.errorMessage ?? 'Login failed. Please try again.',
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
                const LoginHeader(),
                const SizedBox(height: 40),

                // Form Fields
                JobspotTextField(
                  label: 'Email',
                  controller: _emailController,
                  placeholder: 'Enter your email',
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 20),
                JobspotTextField(
                  label: 'Password',
                  controller: _passwordController,
                  placeholder: 'Enter your password',
                  isPassword: true,
                ),
                const SizedBox(height: 16),

                // Checkbox Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _rememberMe = !_rememberMe;
                        });
                      },
                      child: Row(
                        children: [
                          Container(
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              color: _rememberMe
                                  ? JobspotTheme.primaryDark
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: _rememberMe
                                    ? JobspotTheme.primaryDark
                                    : const Color(0xFFD1D5DB),
                                width: 1.5,
                              ),
                            ),
                            child: _rememberMe
                                ? const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 14,
                                  )
                                : null,
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Remember me',
                            style: TextStyle(
                              fontSize: 12,
                              color: JobspotTheme.textLight,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Forgot Password Link
                    GestureDetector(
                      onTap: widget.onForgotPassword,
                      child: const Text(
                        'Forgot Password ?',
                        style: TextStyle(
                          fontSize: 12,
                          color: JobspotTheme.textDark,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 36),

                // Buttons Group listening to controller state changes
                ListenableBuilder(
                  listenable: authController,
                  builder: (context, child) {
                    return JobspotButton(
                      text: 'Login',
                      isLoading: authController.isLoading,
                      onPressed: _handleLogin,
                    );
                  },
                ),
                const SizedBox(height: 16),
                JobspotGoogleButton(
                  text: 'Sign in with Google',
                  onPressed: () {
                    _showSnackbar('Google Sign-In integration is a mockup.', JobspotTheme.primaryAccent);
                  },
                ),
                const SizedBox(height: 28),

                // Foot Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "You don't have an account yet? ",
                      style: TextStyle(
                        fontSize: 12,
                        color: JobspotTheme.textLight,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    GestureDetector(
                      onTap: widget.onSignUp,
                      child: const Text(
                        'Sign up',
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
