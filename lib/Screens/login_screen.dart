import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/app_colors.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';
import 'menu_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  static const String route = '/login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _showPassword = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (_formKey.currentState?.validate() != true) return;

    final prefs = await SharedPreferences.getInstance();
    // If user signed up previously, we’ll reuse their name in Menu.
    // Otherwise set a default display name for first-time login-only flow.
    final existingName = prefs.getString('userName');
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('userName', existingName ?? 'Saurav Patel');

    if (!mounted) return;
    Navigator.pushReplacementNamed(context, MenuScreen.route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Nice top spacing
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text('Welcome Back 👋',
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(
                'Login to continue ordering delicious snacks.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 28),

              // Form
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    CustomTextField(
                      controller: _email,
                      hint: 'Email',
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Enter email' : null,
                    ),
                    const SizedBox(height: 14),
                    CustomTextField(
                      controller: _password,
                      hint: 'Password',
                      icon: Icons.lock_outline,
                      obscure: !_showPassword,
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Enter password' : null,
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          // No backend – keeping this as a placeholder.
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Feature coming soon')),
                          );
                        },
                        child: const Text('Forgot Password?'),
                      ),
                    ),
                    Row(
                      children: [
                        Checkbox(
                          value: _showPassword,
                          onChanged: (v) => setState(() {
                            _showPassword = v ?? false;
                          }),
                        ),
                        const Text('Show password'),
                      ],
                    ),
                    const SizedBox(height: 10),
                    CustomButton(label: 'Login', onPressed: _handleLogin),
                    const SizedBox(height: 14),

                    // First-time choice prompt (UI hint)
                    Text(
                      "New here?",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 6),
                    CustomButton(
                      label: 'Create an account',
                      filled: false,
                      onPressed: () => Navigator.pushReplacementNamed(
                          context, SignUpScreen.route),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
