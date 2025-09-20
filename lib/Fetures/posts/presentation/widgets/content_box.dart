import 'package:flutter/material.dart';

class ContentBox extends StatelessWidget {
  final String content;
  const ContentBox({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.teal.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(content, style: const TextStyle(fontSize: 14)),
    );
  }
}
