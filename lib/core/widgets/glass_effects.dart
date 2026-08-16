// lib/core/widgets/glass_effects.dart
import 'package:flutter/material.dart';

class GlassEffects {
  static Gradient primaryGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF667EEA),
      Color(0xFF764BA2),
    ],
  );

  static Gradient secondaryGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF00C9A7),
      Color(0xFF00D4FF),
    ],
  );

  static Gradient warmGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFF6B6B),
      Color(0xFFFFA500),
    ],
  );

  static Gradient purpleGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF6C63FF),
      Color(0xFFA855F7),
    ],
  );

  static List<BoxShadow> glowShadow = [
    BoxShadow(
      color: Colors.purple.withOpacity(0.4),
      blurRadius: 30,
      spreadRadius: 5,
    ),
  ];

  static List<BoxShadow> softShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 20,
      spreadRadius: 2,
      offset: const Offset(0, 8),
    ),
  ];
}