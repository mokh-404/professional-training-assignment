import 'package:flutter/material.dart';

import '../../core/resources/app_text_styles.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: Center(
        child: Text(
          'Sign Up Screen',
          style: AppTextStyles.darkGreyColor28OpenSansBold,
        ),
      ),
    );
  }
}
