import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'services/user_hive_service.dart';
import 'services/notification_service.dart';
import 'services/db_helper.dart'; 
import 'views/home.dart';
import 'views/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await NotificationService.initialize();

  final loggedIn = await UserHiveService.isLoggedIn();

  runApp(PoopytaApp(isLoggedIn: loggedIn));
}

class PoopytaApp extends StatelessWidget {
  final bool isLoggedIn;
  const PoopytaApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Poopyta',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.grey.shade900),
        useMaterial3: true,
      ),
      home: isLoggedIn ? const HomePage() : const LoginPage(),
    );
  }
}
