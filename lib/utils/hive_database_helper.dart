import 'package:hive/hive.dart';

class HiveDatabaseHelper {
  static final HiveDatabaseHelper instance = HiveDatabaseHelper._init();

  HiveDatabaseHelper._init();

  void initializeHive() {
    Hive.openBox('users');
    Hive.openBox('cars');
    Hive.openBox('bookings');
  }

  Future<void> addUser(Map<String, dynamic> user) async {
    final usersBox = Hive.box('users');
    await usersBox.add(user);
  }

  Future<List<Map<String, dynamic>>> getUsers() async {
    final usersBox = Hive.box('users');
    return usersBox.values.toList().cast<Map<String, dynamic>>();
  }
}
