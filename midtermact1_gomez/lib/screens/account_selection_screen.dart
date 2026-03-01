import 'package:flutter/material.dart';
import 'home_screen.dart';

class AccountSelectionScreen extends StatelessWidget {

  final List<String> users = [
    "User 1",
    "User 2",
    "User 3",
    "User 4",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        title: Text(
          "Choose Account",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white
          ),
        ),

        backgroundColor: Colors.deepPurple,
      ),

      body: GridView.builder(
        padding: EdgeInsets.all(20),
        itemCount: users.length,

        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),

        itemBuilder: (context, index) {
          return Card(
            color: Colors.deepPurple,
            child: InkWell(
              onTap: () {
                // 🔹 FUTURE: Replace with Firebase Auth

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        HomeScreen(username: users[index]),
                  ),
                );
              },
              child: Center(
                child: Text(
                  users[index],
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}