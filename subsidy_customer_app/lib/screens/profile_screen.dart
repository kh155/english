import 'package:flutter/material.dart';
import 'package:subsidy_customer_app/theme/app_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController(text: 'Ahsan Khan');
  final _cnicController = TextEditingController(text: '35202-1234567-1');
  final _phoneController = TextEditingController(text: '0300 1234567');
  String _selectedVehicle = 'Motorcycle';

  final List<String> _vehicles = ['Motorcycle', 'Tractor', 'Commercial'];

  void _saveProfile() {
    // Save to local storage or Firebase
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profile updated successfully!'),
        backgroundColor: AppTheme.primaryColor,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Avatar
            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundColor: AppTheme.primaryColor,
                    child: Icon(Icons.person, size: 50, color: Colors.white),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      color: AppTheme.accentColor,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(8),
                    child: const Icon(Icons.edit, size: 20, color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            
            // Name Input
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                prefixIcon: Icon(Icons.person_outline),
              ),
            ),
            const SizedBox(height: 20),
            
            // Phone Input
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Mobile Number',
                prefixIcon: Icon(Icons.phone),
              ),
            ),
            const SizedBox(height: 20),
            
            // CNIC Input (Usually read-only after registration, but shown here)
            TextField(
              controller: _cnicController,
              enabled: false, // CNIC shouldn't be editable
              decoration: const InputDecoration(
                labelText: 'CNIC (Cannot be changed)',
                prefixIcon: Icon(Icons.credit_card),
                filled: true,
                fillColor: Color(0xFFEEEEEE),
              ),
            ),
            const SizedBox(height: 20),
            
            // Vehicle Selection
            DropdownButtonFormField<String>(
              value: _selectedVehicle,
              decoration: const InputDecoration(
                labelText: 'Registered Vehicle Type',
                prefixIcon: Icon(Icons.directions_car),
              ),
              items: _vehicles.map((String vehicle) {
                return DropdownMenuItem<String>(
                  value: vehicle,
                  child: Text(vehicle),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedVehicle = newValue!;
                });
              },
            ),
            
            const SizedBox(height: 48),
            
            // Save Button
            ElevatedButton(
              onPressed: _saveProfile,
              child: const Text('Save Changes'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _cnicController.dispose();
    _phoneController.dispose();
    super.dispose();
  }
}
