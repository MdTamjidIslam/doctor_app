import 'package:flutter/material.dart';

class GlassTheme {
  static const Color primaryGradientStart = Color(0xFF0F2027);
  static const Color primaryGradientMid = Color(0xFF203A43);
  static const Color primaryGradientEnd = Color(0xFF2C5364);
  static const Color accentCyan = Color(0xFF00D4FF);
  static const Color glassBorder = Color(0x44FFFFFF);

  static LinearGradient backgroundGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryGradientStart, primaryGradientMid, primaryGradientEnd],
  );

  static LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Colors.white.withOpacity(0.15),
      Colors.white.withOpacity(0.05),
    ],
  );

  static BoxDecoration glassDecoration({double borderRadius = 20}) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(borderRadius),
      gradient: cardGradient,
      border: Border.all(color: glassBorder, width: 1.2),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }
}