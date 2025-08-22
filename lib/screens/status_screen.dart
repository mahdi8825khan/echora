import 'package:flutter/material.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Statuses"),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          "No statuses yet!",
          style: TextStyle(
            color: Color(0xFF9C27B0), // neon purple
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}
