import 'package:flutter/material.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Customer Support'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Help Desk'),
            Text('Live Chat'),
            ElevatedButton(
              onPressed: () {
                // Handle support logic here
              },
              child: Text('Contact Support'),
            ),
            Text("Geda Mulatu : 0935251823"),
            SizedBox(
              height: 10,
            ),
            Text("Abdi Tolesa : 0967571823"),
            SizedBox(
              height: 10,
            ),
            Text("Abraham : 0998751823"),
          ],
        ),
      ),
    );
  }
}
