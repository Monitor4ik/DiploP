import 'package:flutter/material.dart';

class DevicesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        DeviceCard(
          name: "Датчик руху",
          topic: "home/motion",
          icon: Icons.motion_photos_on,
        ),
        DeviceCard(
          name: "Вологість",
          topic: "home/humidity",
          icon: Icons.water_drop,
        ),
        DeviceCard(
          name: "Розетка",
          topic: "home/socket",
          icon: Icons.power,
          isSwitch: true,
        ),
      ],
    );
  }
}

class DeviceCard extends StatelessWidget {
  final String name;
  final String topic;
  final IconData icon;
  final bool isSwitch;

  const DeviceCard({
    required this.name,
    required this.topic,
    required this.icon,
    this.isSwitch = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, size: 30),
        title: Text(name),
        subtitle: Text("Топік: $topic"),
        trailing: isSwitch ? Switch(value: false, onChanged: (v) {}) : null,
      ),
    );
  }
}
