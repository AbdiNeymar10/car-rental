import 'package:flutter/material.dart';

class MaintenanceScreen extends StatelessWidget {
  const MaintenanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Maintenance'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Upcoming Maintenance'),
            ElevatedButton(
              onPressed: () {
                // Handle maintenance scheduling logic here
              },
              child: Text('Schedule Maintenance'),
            ),
          ],
        ),
      ),
    );
  }
}
