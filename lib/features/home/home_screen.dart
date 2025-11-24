import 'package:flutter/material.dart';

import '../../core/resources/app_text_styles.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home'), centerTitle: true),
      body: Center(
        child: Text(
          'Welcome to mokh-404!',
          style: AppTextStyles.darkGreyColor28OpenSansBold,
        ),
      ),
    );
  }
}
