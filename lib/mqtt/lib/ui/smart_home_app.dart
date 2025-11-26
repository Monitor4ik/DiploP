import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'devices_screen.dart';
import 'settings_screen.dart';

class SmartHomeApp extends StatefulWidget {
  @override
  _SmartHomeAppState createState() => _SmartHomeAppState();
}

class _SmartHomeAppState extends State<SmartHomeApp> {
  int index = 0;

  final screens = [
    DashboardScreen(),
    DevicesScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Головна"),
          BottomNavigationBarItem(icon: Icon(Icons.devices), label: "Пристрої"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "MQTT"),
        ],
      ),
    );
  }
}
