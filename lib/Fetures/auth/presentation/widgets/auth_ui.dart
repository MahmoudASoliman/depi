import 'package:flutter/material.dart';

class AuthTheme {
  static const Color primary = Color(0xFF1363DF);
  static const Color secondary = Color(0xFF47B5FF);
  static const Color dark = Color(0xFF06283D);

  static BoxDecoration gradientBg(BuildContext context) {
    return const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [dark, primary, secondary],
      ),
    );
  }

  static InputDecoration inputDec(String label, {IconData? icon}) {
    return InputDecoration(
      labelText: label,
      prefixIcon: icon != null ? Icon(icon) : null,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      filled: true,
    );
  }

  static Widget brandHeader({String title = "Welcome"}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.lock_person, size: 32, color: Colors.white),
            SizedBox(width: 8),
            Text(
              "DEPI Auth",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  static Card authCard({required Widget child}) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(padding: const EdgeInsets.all(20), child: child),
    );
  }
}
