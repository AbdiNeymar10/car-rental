// ignore_for_file: unnecessary_import

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'; // For defaultTargetPlatform and kIsWeb
import 'package:sqflite_common_ffi/sqflite_ffi.dart'; // For desktop
import 'package:sqflite/sqflite.dart'; // For mobile
import 'package:hive_flutter/hive_flutter.dart'; // For web
import 'screens/login_screen.dart';
import 'utils/database_helper.dart';
import 'utils/hive_database_helper.dart'; // Helper for Hive

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    // Initialize Hive for web
    await Hive.initFlutter();
    HiveDatabaseHelper.instance.initializeHive();
  } else if (isDesktopPlatform()) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi; // For desktop
  }

  if (!kIsWeb) {
    // Initialize Sqflite for non-web platforms
    await DatabaseHelper.instance.initializeDatabase();
  }

  runApp(const CarRentalApp());
}

// Function to check if the platform is desktop
bool isDesktopPlatform() {
  return [
    TargetPlatform.windows,
    TargetPlatform.linux,
    TargetPlatform.macOS,
  ].contains(defaultTargetPlatform);
}

class CarRentalApp extends StatelessWidget {
  const CarRentalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Car Rental Management',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const LoginPage(),
    );
  }
}
