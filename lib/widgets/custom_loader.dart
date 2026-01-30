import 'package:flutter/material.dart';

class CustomLoader extends StatelessWidget {
  const CustomLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.smartphone, size: 48, color: Colors.grey),
          SizedBox(height: 16),
          Text("Loading Product Data", style: TextStyle(fontWeight: FontWeight.bold)),
          Text("Please wait...", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}