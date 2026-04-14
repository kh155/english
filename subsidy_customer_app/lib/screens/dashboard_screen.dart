import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:subsidy_customer_app/theme/app_theme.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Mock Data
  final String userName = "Ahsan Khan";
  final String vehicleType = "Motorcycle";
  final int totalLimit = 20;
  final int usedFuel = 5;
  int get remainingFuel => totalLimit - usedFuel;
  final String qrData = "USER_ID_12345_SECURE_HASH";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Subsidy Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              // History screen
            },
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Welcome Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundColor: AppTheme.primaryColor,
                      child: Icon(Icons.two_wheeler, color: Colors.white, size: 30),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Welcome, $userName!', style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(fontSize: 20)),
                          const SizedBox(height: 4),
                          Text('Registered: $vehicleType', style: AppTheme.lightTheme.textTheme.bodyMedium),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Fuel Quota Status
            Row(
              children: [
                Expanded(child: _buildQuotaCard("Total Limit", "$totalLimit L", AppTheme.primaryColor)),
                const SizedBox(width: 16),
                Expanded(child: _buildQuotaCard("Used Fuel", "$usedFuel L", Colors.orange)),
                const SizedBox(width: 16),
                Expanded(child: _buildQuotaCard("Remaining", "$remainingFuel L", Colors.green)),
              ],
            ),
            
            const SizedBox(height: 32),
            
            // QR Code Section
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4))
                ]
              ),
              child: Column(
                children: [
                  const Text(
                    'Scan at Petrol Station',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Show this QR code to the pump operator to claim your subsidy.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppTheme.textLight),
                  ),
                  const SizedBox(height: 24),
                  QrImageView(
                    data: qrData,
                    version: QrVersions.auto,
                    size: 200.0,
                    backgroundColor: Colors.white,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.timer, size: 16, color: Colors.red),
                      const SizedBox(width: 4),
                      Text(
                        'Code refreshes in 45s',
                        style: TextStyle(color: Colors.red.shade700, fontWeight: FontWeight.bold),
                      ),
                    ],
                  )
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            const Text(
              'Recent Transactions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark),
            ),
            const SizedBox(height: 12),
            _buildTransactionItem("PSO Station, Lahore", "2 L", "2 days ago"),
            _buildTransactionItem("Shell Pump, Gulberg", "3 L", "1 week ago"),
          ],
        ),
      ),
    );
  }

  Widget _buildQuotaCard(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(title, style: TextStyle(fontSize: 12, color: AppTheme.textLight, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(String location, String amount, String time) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: AppTheme.backgroundColor,
          child: Icon(Icons.local_gas_station, color: AppTheme.primaryColor),
        ),
        title: Text(location, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(time),
        trailing: Text(
          "$amount filled",
          style: const TextStyle(
            color: AppTheme.primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
