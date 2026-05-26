import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'core/di/dependency_injection.dart';
import 'core/theme/theme.dart';
import 'features/onboarding/presentation/screens/logo/logo_screen.dart';
import 'features/onboarding/presentation/screens/splash/splash_screen.dart';
import 'features/auth/presentation/screens/login/login_screen.dart';
import 'features/auth/presentation/screens/signup/signup_screen.dart';
import 'features/auth/presentation/screens/forgot_password/forgot_password_screen.dart';
import 'features/auth/presentation/screens/check_email/check_email_screen.dart';
import 'features/auth/presentation/screens/success/success_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint("Firebase initialization failed: $e");
    // Allow app to run with mock database fallback if initialization fails
  }
  DependencyInjection.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jobspot Prototype',
      debugShowCheckedModeBanner: false,
      theme: JobspotTheme.lightTheme,
      home: const JobspotAppCoordinator(),
    );
  }
}

class JobspotAppCoordinator extends StatefulWidget {
  const JobspotAppCoordinator({super.key});

  @override
  State<JobspotAppCoordinator> createState() => _JobspotAppCoordinatorState();
}

class _JobspotAppCoordinatorState extends State<JobspotAppCoordinator> {
  // Active Screen Index:
  // 0: LogoScreen
  // 1: Onboarding/SplashScreen
  // 2: LoginScreen
  // 3: SignupScreen
  // 4: ForgotPasswordScreen
  // 5: CheckEmailScreen
  // 6: SuccessScreen
  int _activeScreenIndex = 0;

  void _navigateTo(int index) {
    setState(() {
      _activeScreenIndex = index;
    });
  }

  void _showNotification(String message, IconData icon, Color color) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white),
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
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget activeScreen;

    switch (_activeScreenIndex) {
      case 0:
        activeScreen = LogoScreen(
          onTimeout: () => _navigateTo(1),
        );
        break;
      case 1:
        activeScreen = SplashScreen(
          onNext: () => _navigateTo(2),
        );
        break;
      case 2:
        activeScreen = LoginScreen(
          onForgotPassword: () => _navigateTo(4),
          onSignUp: () => _navigateTo(3),
          onLoginSuccess: () {
            _showNotification(
              'Successfully Logged In!',
              Icons.check_circle_outline,
              JobspotTheme.primaryDark,
            );
            _navigateTo(6);
          },
        );
        break;
      case 3:
        activeScreen = SignupScreen(
          onSignIn: () => _navigateTo(2),
          onForgotPassword: () => _navigateTo(4),
          onSignupSuccess: () {
            _showNotification(
              'Account Created Successfully!',
              Icons.check_circle_outline,
              Colors.green,
            );
            _navigateTo(2);
          },
        );
        break;
      case 4:
        activeScreen = ForgotPasswordScreen(
          onBackToLogin: () => _navigateTo(2),
          onResetSuccess: () {
            _showNotification(
              'Reset Email Sent!',
              Icons.send_rounded,
              JobspotTheme.primaryAccent,
            );
            _navigateTo(5);
          },
        );
        break;
      case 5:
        activeScreen = CheckEmailScreen(
          onBackToLogin: () => _navigateTo(2),
          onOpenEmail: () => _navigateTo(6),
          onResendEmail: () {
            _showNotification(
              'Verification email resent!',
              Icons.mail_outline_rounded,
              JobspotTheme.primaryDark,
            );
          },
        );
        break;
      case 6:
        activeScreen = SuccessScreen(
          onContinue: () {
            _showNotification(
              'Welcome to Jobspot!',
              Icons.star_border_rounded,
              JobspotTheme.primaryAccent,
            );
            _navigateTo(1); // Go back to splash onboarding
          },
          onBackToLogin: () {
            DependencyInjection.authController.logout();
            _navigateTo(2);
          },
        );
        break;
      default:
        activeScreen = LogoScreen(
          onTimeout: () => _navigateTo(1),
        );
    }

    return Scaffold(
      body: Stack(
        children: [
          // Elegant animated switcher for seamless screen changes
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            transitionBuilder: (Widget child, Animation<double> animation) {
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0.04, 0),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
              );
            },
            child: KeyedSubtree(
              key: ValueKey<int>(_activeScreenIndex),
              child: activeScreen,
            ),
          ),

          // Beautiful Floating Navigation Controller for Easy Evaluation
          Positioned(
            left: 16,
            bottom: 24,
            child: PopupMenuButton<int>(
              initialValue: _activeScreenIndex,
              onSelected: _navigateTo,
              offset: const Offset(0, -320),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              color: Colors.white,
              elevation: 8,
              icon: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: JobspotTheme.primaryDark,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.layers_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              itemBuilder: (BuildContext context) => <PopupMenuEntry<int>>[
                const PopupMenuItem<int>(
                  value: 0,
                  child: Row(
                    children: [
                      Icon(Icons.crop_original_rounded, size: 18),
                      SizedBox(width: 8),
                      Text('1. Logo (Splash 1)'),
                    ],
                  ),
                ),
                const PopupMenuItem<int>(
                  value: 1,
                  child: Row(
                    children: [
                      Icon(Icons.explore_outlined, size: 18),
                      SizedBox(width: 8),
                      Text('2. Splash Screen'),
                    ],
                  ),
                ),
                const PopupMenuItem<int>(
                  value: 2,
                  child: Row(
                    children: [
                      Icon(Icons.login_rounded, size: 18),
                      SizedBox(width: 8),
                      Text('3. Login Screen'),
                    ],
                  ),
                ),
                const PopupMenuItem<int>(
                  value: 3,
                  child: Row(
                    children: [
                      Icon(Icons.person_add_alt_1_rounded, size: 18),
                      SizedBox(width: 8),
                      Text('4. Sign Up Screen'),
                    ],
                  ),
                ),
                const PopupMenuItem<int>(
                  value: 4,
                  child: Row(
                    children: [
                      Icon(Icons.lock_reset_rounded, size: 18),
                      SizedBox(width: 8),
                      Text('5. Forgot Password'),
                    ],
                  ),
                ),
                const PopupMenuItem<int>(
                  value: 5,
                  child: Row(
                    children: [
                      Icon(Icons.mark_email_read_rounded, size: 18),
                      SizedBox(width: 8),
                      Text('6. Check Your Email'),
                    ],
                  ),
                ),
                const PopupMenuItem<int>(
                  value: 6,
                  child: Row(
                    children: [
                      Icon(Icons.check_circle_outline_rounded, size: 18),
                      SizedBox(width: 8),
                      Text('7. Successfully'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
