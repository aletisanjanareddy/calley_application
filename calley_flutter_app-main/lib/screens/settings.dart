import 'package:flutter/material.dart';
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
      ListTile(
      leading: CircleAvatar(
      backgroundImage: AssetImage('assets/images/profile.png'),
    ),
    title: Text("Hello Swati",style: TextStyle(fontSize:14,color: Colors.white)),
    subtitle: Text("Calley Personal",
    style: TextStyle(fontSize:18,color: Colors.white),),
    ),
        ],
      ),
    );
  }
}
