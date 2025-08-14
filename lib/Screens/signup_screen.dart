import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';
import 'menu_screen.dart';
import 'login_screen.dart';

class SignUpScreen extends StatefulWidget {
  static const String route = '/signup';
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _contact = TextEditingController();
  final _email = TextEditingController();
  final _address = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _contact.dispose();
    _email.dispose();
    _address.dispose();
    super.dispose();
  }

  Future<void> _handleSignUp() async {
    if (_formKey.currentState?.validate() != true) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userName', _name.text.trim());
    await prefs.setString('contact', _contact.text.trim());
    await prefs.setString('email', _email.text.trim());
    await prefs.setString('address', _address.text.trim());
    await prefs.setBool('isLoggedIn', true);

    if (!mounted) return;
    Navigator.pushReplacementNamed(context, MenuScreen.route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Create Account ✨',
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(
                'Fill in the details to get started.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 28),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    CustomTextField(
                      controller: _name,
                      hint: 'Name',
                      icon: Icons.person_outline,
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Enter name' : null,
                    ),
                    const SizedBox(height: 14),
                    CustomTextField(
                      controller: _contact,
                      hint: 'Contact No.',
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Enter contact no.' : null,
                    ),
                    const SizedBox(height: 14),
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
                      controller: _address,
                      hint: 'Address',
                      icon: Icons.location_on_outlined,
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Enter address' : null,
                    ),
                    const SizedBox(height: 20),
                    CustomButton(label: 'Sign Up', onPressed: _handleSignUp),
                    const SizedBox(height: 14),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                            context, LoginScreen.route);
                      },
                      child: const Text('Already have an account? Login'),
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
