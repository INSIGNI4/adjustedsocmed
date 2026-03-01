import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {

  final String name;

  ProfileScreen({required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: Center(
        child: Text(
          "$name Profile Screen",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}