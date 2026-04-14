import 'package:flutter/material.dart';
import 'package:subsidy_customer_app/screens/login_screen.dart';
import 'package:subsidy_customer_app/theme/app_theme.dart';

void main() {
  runApp(const FuelSubsidyApp());
}

class FuelSubsidyApp extends StatelessWidget {
  const FuelSubsidyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fuel Subsidy Customer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
    );
  }
}
