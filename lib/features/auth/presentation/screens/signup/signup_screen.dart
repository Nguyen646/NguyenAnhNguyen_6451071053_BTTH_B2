import 'package:flutter/material.dart';
import '../../../../../../core/theme/theme.dart';
import '../../../../../../core/widgets/custom_text_field.dart';
import '../../../../../../core/widgets/primary_button.dart';
import '../../../../../../core/di/dependency_injection.dart';
import 'widgets/signup_header.dart';

class SignupScreen extends StatefulWidget {
  final VoidCallback onSignIn;
  final VoidCallback onForgotPassword;
  final VoidCallback onSignupSuccess;

  const SignupScreen({
    super.key,
    required this.onSignIn,
    required this.onForgotPassword,
    required this.onSignupSuccess,
  });

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nameController = TextEditingController(text: 'Brandon Louis');
  final _emailController = TextEditingController(text: 'brandonelouis@gmail.com');
  final _passwordController = TextEditingController(text: '123456');
  bool _rememberMe = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleSignup() async {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      _showSnackbar('Please fill in all fields', Colors.red);
      return;
    }

    if (password.length < 6) {
      _showSnackbar('Password must be at least 6 characters long', Colors.red);
      return;
    }

    final authController = DependencyInjection.authController;
    final success = await authController.signUp(email, password, name);

    if (!mounted) return;

    if (success) {
      widget.onSignupSuccess();
    } else {
      _showSnackbar(
        authController.errorMessage ?? 'Signup failed. Please try again.',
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
                const SignupHeader(),
                const SizedBox(height: 32),

                // Inputs
                JobspotTextField(
                  label: 'Full name',
                  controller: _nameController,
                  placeholder: 'Enter your full name',
                ),
                const SizedBox(height: 18),
                JobspotTextField(
                  label: 'Email',
                  controller: _emailController,
                  placeholder: 'Enter your email address',
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 18),
                JobspotTextField(
                  label: 'Password',
                  controller: _passwordController,
                  placeholder: 'Choose password',
                  isPassword: true,
                ),
                const SizedBox(height: 16),

                // Remember + Forgot Row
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
                const SizedBox(height: 32),

                // Signup buttons
                ListenableBuilder(
                  listenable: authController,
                  builder: (context, child) {
                    return JobspotButton(
                      text: 'Sign Up',
                      isLoading: authController.isLoading,
                      onPressed: _handleSignup,
                    );
                  },
                ),
                const SizedBox(height: 16),
                JobspotGoogleButton(
                  text: 'Sign up with Google',
                  isLightPurpleBg: true,
                  onPressed: () {
                    _showSnackbar('Google Sign-In integration is a mockup.', JobspotTheme.primaryAccent);
                  },
                ),
                const SizedBox(height: 24),

                // Redirect Footer Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Already have an account? ',
                      style: TextStyle(
                        fontSize: 12,
                        color: JobspotTheme.textLight,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    GestureDetector(
                      onTap: widget.onSignIn,
                      child: const Text(
                        'Sign in',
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
