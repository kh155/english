import 'package:flutter/material.dart';
import 'package:subsidy_customer_app/theme/app_theme.dart';
import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController();
  final _cnicController = TextEditingController();

  void _submitLogin() {
    // Basic validation placeholder
    if (_phoneController.text.isNotEmpty && _cnicController.text.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const OtpScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter both CNIC and Phone Number')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 60),
            // Header
            const Icon(Icons.water_drop, size: 80, color: Colors.white),
            const SizedBox(height: 20),
            const Text(
              'Fuel Subsidy App',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Government of Pakistan',
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 40),
            
            // Login Form Container
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(32),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Welcome Back',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Login with your CNIC and registered mobile number',
                        style: TextStyle(color: AppTheme.textLight),
                      ),
                      const SizedBox(height: 32),
                      
                      // CNIC Field
                      TextField(
                        controller: _cnicController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'CNIC Number',
                          hintText: 'e.g. 35202-1234567-1',
                          prefixIcon: Icon(Icons.badge, color: AppTheme.primaryColor),
                        ),
                      ),
                      const SizedBox(height: 20),
                      
                      // Phone Field
                      TextField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Mobile Number',
                          hintText: 'e.g. 0300 1234567',
                          prefixIcon: Icon(Icons.phone_android, color: AppTheme.primaryColor),
                        ),
                      ),
                      const SizedBox(height: 40),
                      
                      // Login Button
                      ElevatedButton(
                        onPressed: _submitLogin,
                        child: const Text('Send OTP'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
