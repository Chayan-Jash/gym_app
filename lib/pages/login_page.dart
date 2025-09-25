import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gym_app/pages/home_page.dart';
import 'package:gym_app/pages/signup_page.dart';

import 'forgot_password.dart'; // Assuming StylishGymHomeComponent might be related or HomePage is the actual target

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController(text: 'johncharle@gmail.com');
  final _pwdCtrl = TextEditingController();
  bool _pwdVisible = false;

  // Color system derived from attached WhatsApp-like dark UI
  // Primary neon gradients and tints
  static const Color kBg = Color(0xFF0E0F12);        // deep charcoal
  static const Color kSurface = Color(0xFF121417);   // card surface
  static const Color kText = Color(0xFFE7F5ED);      // high-emphasis text
  static const Color kSubtle = Color(0xFF9FB1A8);    // secondary text
  static const Color kAccent = Color(0xFF2AF598);    // neon green
  static const Color kAccentAlt = Color(0xFF00E6A8); // teal-green
  static const Color kAccentDim = Color(0xFF00C78B); // pressed/hover
  static const Color kIcon = Color(0xFF7BECA2);      // icon tint

  LinearGradient get _primaryGradient => const LinearGradient(
    colors: [kAccent, kAccentAlt],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  @override
  void dispose() {
    _emailCtrl.dispose();
    _pwdCtrl.dispose();
    super.dispose();
  }

  void _onLogin() {
    if (_formKey.currentState?.validate() ?? false) {
      // TODO: Integrate with backend auth (email/password or OAuth)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Logging in...')),
      );
      // Navigate to home page after "login"
      // Assuming StylishGymHomeComponent is the correct page.
      // If HomePage is intended, replace StylishGymHomeComponent() with HomePage()
      Get.to(() => StylishGymHomeComponent());
    }
  }

  void _onGuest() {
    // TODO: Navigate into app in guest mode (limited features)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Continuing as guest...')),
    );
  }

  void _onForgot() {
    // TODO: Navigate to forgot password flow
    Get.to(() => ForgotPasswordPage());
  }

  void _onSignup() {
    // TODO: Navigate to sign up screen
    Get.to(() => SignUpPage());
  }

  InputBorder _outline(Color c) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: BorderSide(color: c, width: 1),
  );

  @override
  Widget build(BuildContext context) { // Changed from Future<Widget> async to Widget
    final theme = ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: kBg,
      colorScheme: const ColorScheme.dark(
        primary: kAccent,
        secondary: kAccentAlt,
        surface: kSurface,
        onSurface: kText,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 34,
          fontWeight: FontWeight.w700,
          color: kText,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: kSubtle,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: kSurface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: const TextStyle(color: kSubtle),
        labelStyle: const TextStyle(color: kSubtle),
        enabledBorder: _outline(const Color(0xFF1E2126)),
        focusedBorder: _outline(kAccent),
        errorBorder: _outline(Colors.redAccent),
        focusedErrorBorder: _outline(Colors.redAccent),
        prefixIconColor: kIcon,
        suffixIconColor: kIcon,
      ),
    );

    return Theme(
      data: theme,
      child: Scaffold(
        body: SafeArea(
          minimum: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 18),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 18),
                      Text('Log in', style: theme.textTheme.headlineMedium),
                      const SizedBox(height: 28),
                      Text('Email address', style: theme.textTheme.bodyMedium),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          hintText: 'Enter your email',
                          prefixIcon: Icon(Icons.mail_outline),
                        ),
                        validator: (v) {
                          final s = v?.trim() ?? '';
                          final ok = RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(s);
                          if (!ok) return 'Enter a valid email';
                          return null;
                        },
                      ),
                      const SizedBox(height: 18),
                      Text('Password', style: theme.textTheme.bodyMedium),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _pwdCtrl,
                        obscureText: !_pwdVisible,
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          hintText: 'Enter your password',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            tooltip: _pwdVisible ? 'Hide password' : 'Show password',
                            icon: Icon(
                              _pwdVisible ? Icons.visibility : Icons.visibility_off,
                            ),
                            onPressed: () => setState(() {
                              _pwdVisible = !_pwdVisible;
                            }),
                          ),
                        ),
                        validator: (v) {
                          final s = v ?? '';
                          if (s.length < 6) return 'Minimum 6 characters';
                          return null;
                        },
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: _onForgot,
                          child: const Text('Forgot password?'),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Gradient primary button
                      SizedBox(
                        height: 56,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: _primaryGradient,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: ElevatedButton(
                            onPressed: _onLogin, // Changed to call _onLogin method
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                              foregroundColor: const Color(0xFF04261A),
                              textStyle: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            child: const Text('Log in'),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Ghost/outline Guest Mode button
                      SizedBox(
                        height: 52,
                        child: OutlinedButton(
                          onPressed: _onGuest,
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: kAccentAlt, width: 1.4),
                            foregroundColor: kText,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.remove_red_eye_outlined, color: kIcon),
                              SizedBox(width: 8),
                              Text('Guest Mode'),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Center(
                        child: Wrap(
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              "Don't have an account? ",
                              style: theme.textTheme.bodyMedium,
                            ),
                            TextButton(
                              onPressed: _onSignup,
                              child: const Text(
                                'Sign up',
                                style: TextStyle(
                                  color: kAccent,
                                  fontWeight: FontWeight.w700,
                                  decoration: TextDecoration.underline,
                                  decorationColor: kAccent,
                                  decorationThickness: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Placeholder for StylishGymHomeComponent if it's not defined elsewhere
// class StylishGymHomeComponent extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(appBar: AppBar(title: Text("Home Page")));
//   }
// }
