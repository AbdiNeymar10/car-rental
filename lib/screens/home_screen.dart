import 'package:flutter/material.dart';
import 'package:cart_car/screens/car_list_screen.dart';
import 'package:cart_car/screens/booking_screen.dart';
//import 'package:cart_car/screens/payment_screen.dart';
//import 'package:cart_car/screens/maintenance_screen.dart';
import 'package:cart_car/screens/reports_screen.dart';
import 'package:cart_car/screens/support_screen.dart';
import 'package:cart_car/screens/add_car.dart'; // Import add_car.dart

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final List<Map<String, String>> _cars = [
    {
      'brand': 'Toyota',
      'image':
          'https://images.pexels.com/photos/17590508/pexels-photo-17590508/free-photo-of-a-red-mercedes-benz-gt-s-on-a-parking-lot.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load',
      'name': 'Corolla',
      'model': '2023',
      'price': '2000.Birr/day',
    },
    {
      'brand': 'Tesla',
      'image':
          'https://images.pexels.com/photos/9265834/pexels-photo-9265834.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load',
      'name': 'Model S',
      'model': '2023',
      'price': '5000.Birr/day',
    },
    {
      'brand': 'BMW',
      'image':
          'https://images.pexels.com/photos/12788921/pexels-photo-12788921.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load',
      'name': 'X5',
      'model': '2022',
      'price': '7000.Birr/day',
    },
    // Add more cars as needed
  ];

  String _searchQuery = '';

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _addCar(Map<String, String> newCar) {
    setState(() {
      _cars.add(newCar);
    });
  }

  void _logout() {
    // Handle logout action
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    // Filter cars based on search query
    final filteredCars = _cars.where((car) {
      final brand = car['brand']?.toLowerCase() ?? '';
      final query = _searchQuery.toLowerCase();
      return brand.contains(query);
    }).toList();
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        backgroundColor: Colors.teal,
        actions: <Widget>[
          PopupMenuButton<String>(
            onSelected: (String value) {
              if (value == 'logout') {
                _logout();
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'logout',
                child: ListTile(
                  leading: Icon(Icons.logout),
                  title: Text('Logout'),
                ),
              ),
            ],
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.teal,
              ),
              child: Text(
                'Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.car_rental, color: Colors.teal),
              title: Text('Car Inventory'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => CarListScreen(cars: _cars)),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.book_online, color: Colors.teal),
              title: Text('Bookings'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const BookingScreen()),
                );
              },
            ),
            /*ListTile(
              leading: Icon(Icons.payment, color: Colors.teal),
              title: Text('Payments'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const PaymentScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.build, color: Colors.teal),
              title: Text('Maintenance'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const MaintenanceScreen()),
                );
              },
            ),*/
            ListTile(
              leading: Icon(Icons.report, color: Colors.teal),
              title: Text('Reports'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ReportsScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.support_agent, color: Colors.teal),
              title: Text('Customer Support'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const SupportScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.add, color: Colors.teal),
              title: Text('Add Car'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => AddCarScreen(onCarAdded: _addCar)),
                );
              },
            ),
          ],
        ),
      ),
      body: _selectedIndex == 0
          ? Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Search by brand...',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: filteredCars.length,
                    itemBuilder: (context, index) {
                      final car = filteredCars[index];
                      return Card(
                        margin: EdgeInsets.all(10.0),
                        elevation: 5.0,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.network(
                              car['image'] ?? '',
                              height: 150,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    car['brand'] ?? '',
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(height: 5),
                                  Text('Name: ${car['name']}'),
                                  Text('Model: ${car['model']}'),
                                  Text('Price: ${car['price']}'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            )
          : Center(
              child: Text(
                _selectedIndex == 1
                    ? 'Rent'
                    : _selectedIndex == 2
                        ? 'Reports'
                        : 'Customer Support',
                style: TextStyle(fontSize: 24),
              ),
            ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book_online),
            label: 'Rent',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.report),
            label: 'Reports',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.amber[800],
        onTap: _onItemTapped,
        backgroundColor: Colors.teal,
        unselectedItemColor: Colors.teal[200],
      ),
    );
  }
}
