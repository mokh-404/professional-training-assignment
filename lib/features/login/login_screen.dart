import 'package:flutter/material.dart';

import '../../core/resources/app_button_styles.dart';
import '../../core/resources/app_text_styles.dart';
import 'widgets/login_text_field.dart';

import '../../core/resources/app_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _login() {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email == 'example@gmail.com' && password == 'example') {
      Navigator.pushReplacementNamed(context, Routes.homeRoute);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid email or password'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Welcome Back 👋',
                  style: AppTextStyles.darkGreyColor28OpenSansBold,
                ),
                const SizedBox(height: 8),
                Text(
                  'Sign in to continue exploring your library.',
                  style: AppTextStyles.greyColor16Regular,
                ),
                const SizedBox(height: 32),
                LoginTextField(
                  label: 'Email Address',
                  hintText: 'name@example.com',
                  controller: _emailController,
                ),
                const SizedBox(height: 16),
                LoginTextField(
                  label: 'Password',
                  hintText: '••••••••',
                  obscureText: true,
                  controller: _passwordController,
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Forgot Password feature coming soon!'),
                        ),
                      );
                    },
                    child: Text(
                      'Forgot Password?',
                      style: AppTextStyles.primaryColor14RobotoMedium,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _login,
                  style: AppButtonStyles.primaryButtonStyle,
                  child: Text(
                    'Login',
                    style: AppTextStyles.whiteColor16OpenSansBold,
                  ),
                ),
                const SizedBox(height: 32), // Added some spacing at bottom
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: AppTextStyles.greyColor16Regular,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, Routes.signupRoute);
                      },
                      child: Text(
                        'Create one',
                        style: AppTextStyles.primaryColor14RobotoMedium
                            .copyWith(fontWeight: FontWeight.w600),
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
