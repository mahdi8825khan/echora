import 'package:flutter/material.dart';

class NeonLoader extends StatelessWidget {
  const NeonLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return CircularProgressIndicator(
      valueColor: AlwaysStoppedAnimation<Color>(Colors.pinkAccent),
      backgroundColor: Colors.blueAccent.withOpacity(0.3),
      strokeWidth: 5,
    );
  }
}
