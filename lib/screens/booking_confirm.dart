import 'package:flutter/material.dart';
import 'home_screen.dart';

class BookingConfirmationScreen extends StatelessWidget {
  final Map<String, String> car;

  const BookingConfirmationScreen({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Confirmation'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Thank you for booking ${car['brand']} - ${car['model']}!',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                  (route) => false, // Remove all previous routes
                );
              },
              child: const Text('Successfully rented'),
            ),
          ],
        ),
      ),
    );
  }
}

//
