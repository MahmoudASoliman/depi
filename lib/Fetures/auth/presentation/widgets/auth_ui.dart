import 'package:flutter/material.dart';

class AuthTheme {
  static const Color primary = Color(0xFF0F49B9);
  static const Color secondary = Color(0xFF7BAAF7);
  static const Color dark = Color(0xFF0D1B2A);

  static BoxDecoration gradientBg() => const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [dark, primary, secondary],
    ),
  );

  static InputDecoration inputDec(String label, {IconData? icon}) => InputDecoration(
    labelText: label,
    prefixIcon: icon != null ? Icon(icon) : null,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    filled: true,
  );

  static Widget brandHeader(String title) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: const [
          Icon(Icons.lock_outline, color: Colors.white, size: 28),
          SizedBox(width: 8),
          Text('Auth', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
        ],
      ),
      const SizedBox(height: 6),
      Text(title, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
    ],
  );

  static Card authCard({required Widget child}) => Card(
    elevation: 8,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    child: Padding(padding: const EdgeInsets.all(20), child: child),
  );
}
