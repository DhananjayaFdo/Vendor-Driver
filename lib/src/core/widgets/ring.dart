import 'package:flutter/material.dart';

class Ring extends StatelessWidget {
  final double size, opacity;
  const Ring(this.size, this.opacity, {super.key});
  @override
  Widget build(_) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(
        color: Colors.white.withValues(alpha: opacity),
        width: 1.5,
      ),
    ),
  );
}
