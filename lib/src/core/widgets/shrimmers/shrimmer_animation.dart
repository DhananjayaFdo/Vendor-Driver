import 'package:flutter/material.dart';

class ShrimmerAnimation extends StatefulWidget {
  final Widget Function(Animation<double> anim) builder;
  const ShrimmerAnimation({super.key, required this.builder});

  @override
  State<ShrimmerAnimation> createState() => _ShrimmerAnimationState();
}

class _ShrimmerAnimationState extends State<ShrimmerAnimation> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();

    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, _) => widget.builder(_anim),
    );
  }
}
