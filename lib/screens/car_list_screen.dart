import 'package:flutter/material.dart';
import 'package:cart_car/screens/car_detail_screen.dart';

class CarListScreen extends StatefulWidget {
  final List<Map<String, String>> cars;

  const CarListScreen({super.key, required this.cars});

  @override
  _CarListScreenState createState() => _CarListScreenState();
}

class _CarListScreenState extends State<CarListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Car List'),
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        itemCount: widget.cars.length,
        itemBuilder: (context, index) {
          final car = widget.cars[index];
          return ListTile(
            title: Text(car['brand'] ?? 'Unknown Brand'),
            subtitle: Text('${car['model']}, ${car['year']}'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => CarDetailScreen(
                          car: car,
                        )),
              );
            },
          );
        },
      ),
    );
  }
}
