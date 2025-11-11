import 'package:flutter/material.dart';
import 'package:cart_car/screens/payment_screen.dart';

class CarDetailScreen extends StatelessWidget {
  final Map<String, String> car;

  const CarDetailScreen({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Car Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Image.network(car['image'] ?? '', height: 200, fit: BoxFit.cover),
            const SizedBox(height: 16),
            Text('Brand: ${car['brand']}',
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Model: ${car['model']}'),
            Text('Year: ${car['year']}'),
            Text('Price: ${car['price']}'),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PaymentScreen(
                      car: car,
                    ),
                  ),
                );
              },
              child: const Text('Book Now'),
            ),
          ],
        ),
      ),
    );
  }
}
