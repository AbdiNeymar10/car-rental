import 'package:flutter/material.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Booking'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Select Car'),
            Text('Select Dates'),
            ElevatedButton(
              onPressed: () {
                // Handle booking logic here
              },
              child: Text('Confirm Booking'),
            ),
          ],
        ),
      ),
    );
  }
}
