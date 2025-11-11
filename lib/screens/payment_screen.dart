// ignore_for_file: unused_element

import 'package:flutter/material.dart';
import 'booking_confirm.dart';

class PaymentScreen extends StatefulWidget {
  final Map<String, String> car; // Ensure car has String keys and values.

  const PaymentScreen({super.key, required this.car});

  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final TextEditingController _paymentController = TextEditingController();

  void _processPayment() {
    final paymentAmount = double.tryParse(_paymentController.text) ?? 0.0;
    final carPrice = double.tryParse(widget.car['price'] ?? '0') ?? 0.0;

    if (paymentAmount >= carPrice) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => BookingConfirmationScreen(car: widget.car),
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Error'),
            content: const Text(
                'Insufficient payment amount. Please enter the correct amount.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('Enter Payment Details'),
            Text('Car Price: ${widget.car['price']}'),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: _paymentController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Payment Amount',
                ),
              ),
            ),
            ElevatedButton(
              onPressed: _processPayment,
              child: const Text('Make Payment'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _paymentController.dispose();
    super.dispose();
  }
}
