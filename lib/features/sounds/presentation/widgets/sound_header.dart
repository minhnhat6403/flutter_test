import 'package:flutter/material.dart';

class SoundHeader extends StatelessWidget {
  const SoundHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Sounds',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          Icon(Icons.search, color: Colors.white, size: 28),
        ],
      ),
    );
  }
}
