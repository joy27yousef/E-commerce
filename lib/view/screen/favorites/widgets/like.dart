import 'package:flutter/material.dart';

class Like extends StatelessWidget {
  const Like({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 8,
      right: 8,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.8),
          shape: BoxShape.circle,
        ),
        child: const Padding(
          padding: EdgeInsets.all(4.0),
          child: Icon(Icons.favorite, color: Colors.red, size: 22),
        ),
      ),
    );
  }
}
