// lib/core/widgets/glowing_icon.dart
import 'package:flutter/material.dart';
import 'glass_effects.dart';

class GlowingIcon extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final double glowRadius;

  const GlowingIcon({
    super.key,
    required this.icon,
    this.color = Colors.white,
    this.size = 32,
    this.glowRadius = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.4),
                blurRadius: glowRadius,
                spreadRadius: 2,
              ),
            ],
          ),
        ),
        Icon(icon, color: color, size: size),
      ],
    );
  }
}