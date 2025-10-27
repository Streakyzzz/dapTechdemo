import 'package:flutter/material.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFEFEFEF),
      appBar: AppBar(
        title: Text("预警设置"),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
    );
  }
}
