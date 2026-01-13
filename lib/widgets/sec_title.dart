import 'package:flutter/material.dart';

class SecTitle extends StatelessWidget {
  final String text;
  const SecTitle({super.key, required this.text});

  @override
  Widget build(BuildContext context) {

      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(
          text,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      );


  }
}
