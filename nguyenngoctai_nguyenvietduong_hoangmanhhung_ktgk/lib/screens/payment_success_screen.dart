import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import 'cuisine_screen.dart';

class PaymentSuccessScreen extends StatelessWidget {
  final double totalPay;
  const PaymentSuccessScreen({super.key, required this.totalPay});

  @override
  Widget build(BuildContext context) {
    final cents = ((totalPay % 1) * 100).round().toString().padLeft(2, '0');
    final whole = totalPay.floor();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Payment Complete'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Payment Successful',
                style: TextStyle(
                  color: AppTheme.success,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  size: 64,
                  color: AppTheme.success,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Your payment has been approved!',
                style: TextStyle(color: AppTheme.success, fontSize: 15),
              ),
              const SizedBox(height: 40),
              RichText(
                text: TextSpan(
                  style: const TextStyle(color: AppTheme.textPrimary),
                  children: [
                    const TextSpan(
                      text: '₹ ',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text: '$whole',
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text: '.$cents',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 50),
              ElevatedButton(
                onPressed: () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const CuisineScreen()),
                  (_) => false,
                ),
                child: const Text('Back to Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
