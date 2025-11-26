import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final serverController = TextEditingController(text: "test.mosquitto.org");
  final portController = TextEditingController(text: "1883");
  final topicController = TextEditingController(text: "home/#");

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Text("MQTT Налаштування", style: TextStyle(fontSize: 20)),
          TextField(controller: serverController, decoration: InputDecoration(labelText: "Сервер")),
          TextField(controller: portController, decoration: InputDecoration(labelText: "Порт")),
          TextField(controller: topicController, decoration: InputDecoration(labelText: "Топік")),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            child: Text("Зберегти"),
          )
        ],
      ),
    );
  }
}
