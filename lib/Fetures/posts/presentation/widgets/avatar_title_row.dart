import 'package:flutter/material.dart';

class AvatarTitleRow extends StatelessWidget {
  final String title;
  final IconData icon;

  const AvatarTitleRow({
    super.key,
    required this.title,
    this.icon = Icons.person,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: Colors.teal,
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
