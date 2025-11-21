import 'package:flutter/material.dart';

import '../../core/resources/app_button_styles.dart';
import '../../core/resources/app_colors.dart';
import '../../core/resources/app_text_styles.dart';
import 'widgets/login_text_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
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
              const LoginTextField(
                label: 'Email Address',
                hintText: 'name@example.com',
              ),
              const SizedBox(height: 16),
              const LoginTextField(
                label: 'Password',
                hintText: '••••••••',
                obscureText: true,
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    'Forgot Password?',
                    style: AppTextStyles.primaryColor14RobotoMedium,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {},
                style: AppButtonStyles.primaryButtonStyle,
                child: Text(
                  'Login',
                  style: AppTextStyles.whiteColor16OpenSansBold,
                ),
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account?",
                    style: AppTextStyles.greyColor16Regular,
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Create one',
                      style: AppTextStyles.primaryColor14RobotoMedium.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

