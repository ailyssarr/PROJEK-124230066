import 'dart:async';
import 'package:flutter/material.dart';
import 'package:poopyta/services/notification_service.dart';
import 'record.dart';
import 'calendar.dart';
import 'nutrition.dart';
import 'kesan_pesan.dart';
import 'profile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeContent(),
    CalendarPage(),
    NutritionPage(),
    KesanPesanPage(),
    ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50, 
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.grey.shade900, 
        unselectedItemColor: Colors.grey.shade600, 
        backgroundColor: Colors.grey.shade100, 
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.grey.shade900), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month, color: Colors.grey.shade900), label: 'Calendar'),
          BottomNavigationBarItem(icon: Icon(Icons.fastfood, color: Colors.grey.shade900), label: 'Nutrition'),
          BottomNavigationBarItem(icon: Icon(Icons.message, color: Colors.grey.shade900), label: 'Kesan'),
          BottomNavigationBarItem(icon: Icon(Icons.person, color: Colors.grey.shade900), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  late Timer _timer;
  DateTime currentTime = DateTime.now();
  String selectedZone = 'WIB';

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        currentTime = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  DateTime getConvertedTime() {
    switch (selectedZone) {
      case 'WITA':
        return currentTime.toUtc().add(const Duration(hours: 8));
      case 'WIT':
        return currentTime.toUtc().add(const Duration(hours: 9));
      case 'LONDON':
        return currentTime.toUtc();
      default:
        return currentTime.toUtc().add(const Duration(hours: 7));
    }
  }

  @override
  Widget build(BuildContext context) {
    final convertedTime = getConvertedTime();

    return Stack(
      children: [
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 60),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "POOPYTA",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade900, 
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  "Track your daily poop and stay healthy!",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey.shade700), 
                ),
                const SizedBox(height: 40),

              
                SizedBox(
                  width: 220,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade300, 
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const RecordPage()),
                      );
                    },
                    child: Text(
                      "Record Now",
                      style: TextStyle(
                        color: Colors.grey.shade900, 
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: 220,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade300,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      NotificationService.showNotification(
                        title: "Poopyta Reminder",
                        body: "Sudah poop hari ini belum?",
                      );
                    },
                    child: Text(
                      "Test Notification",
                      style: TextStyle(color: Colors.grey.shade900),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        Positioned(
          top: 40,
          left: 20,
          child: Row(
            children: [
              Icon(Icons.access_time, color: Colors.grey.shade900, size: 22), 
              const SizedBox(width: 5),
              Text(
                "${convertedTime.hour.toString().padLeft(2, '0')}:${convertedTime.minute.toString().padLeft(2, '0')}:${convertedTime.second.toString().padLeft(2, '0')} $selectedZone",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade900, 
                ),
              ),
              const SizedBox(width: 10),
              DropdownButton<String>(
                value: selectedZone,
                underline: const SizedBox(),
                dropdownColor: Colors.grey.shade100, 
                style: TextStyle(color: Colors.grey.shade900),
                items: const [
                  DropdownMenuItem(value: 'WIB', child: Text("WIB")),
                  DropdownMenuItem(value: 'WITA', child: Text("WITA")),
                  DropdownMenuItem(value: 'WIT', child: Text("WIT")),
                  DropdownMenuItem(value: 'LONDON', child: Text("London")),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedZone = value!;
                  });
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}