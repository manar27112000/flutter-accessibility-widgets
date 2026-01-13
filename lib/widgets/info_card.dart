import 'package:flutter/material.dart';

class InfoCard extends StatelessWidget {
  String title;
  String description;
  Widget child;

 InfoCard({super.key, required this.title, required this.description, required this.child});

  @override
  Widget build(BuildContext context) {
    return   Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text(description, style: TextStyle(color: Colors.grey.shade700)),
            const Divider(height: 24),
            Center(child: child),
          ],
        ),
      ),
    );
}}
