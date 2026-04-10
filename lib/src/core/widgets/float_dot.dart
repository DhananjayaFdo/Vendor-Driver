import 'package:flutter/material.dart';

class FloatDot extends StatefulWidget {
  final double size;
  final int delay;
  const FloatDot(
    this.size, {
    super.key,
    required this.delay,
  });
  @override
  State<FloatDot> createState() => _FloatDotState();
}

class _FloatDotState extends State<FloatDot> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 2800 + widget.delay),
    )..repeat(reverse: true);
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _anim,
    builder: (_, __) => Transform.translate(
      offset: Offset(0, -_anim.value * 9),
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(.28),
          border: Border.all(color: Colors.white.withOpacity(.55), width: 1),
        ),
      ),
    ),
  );
}
