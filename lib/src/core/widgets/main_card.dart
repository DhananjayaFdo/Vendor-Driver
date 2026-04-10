import 'package:flutter/material.dart';

class MainCard extends StatefulWidget {
  final Size size;
  final double borderRadius;
  final Gradient? gradient;
  final Color? backgroundColor;
  final double backgroundOpacity;
  final Color? borderColor;
  final double borderWidth;
  final double borderOpacity;
  final bool showShadow;
  final Color? shadowColor;
  final double shadowBlur;
  final Offset shadowOffset;
  final double shadowOpacity;
  final Widget content;
  final bool? hasSize;
  final EdgeInsetsGeometry? padding;

  // ── Tap callbacks ──────────────────────────────────────────
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  // ── Pressed-state overrides ────────────────────────────────
  final Color? pressedBackgroundColor;
  final double? pressedBackgroundOpacity;
  final Color? pressedBorderColor;
  final double? pressedBorderOpacity;
  final double? pressedBorderWidth;
  final Color? pressedShadowColor;
  final double? pressedShadowOpacity;
  final double? pressedShadowBlur;
  final Gradient? pressedGradient;
  final double pressedScale;

  // ── Animation ──────────────────────────────────────────────
  final Duration animationDuration;
  final Curve animationCurve;

  const MainCard({
    super.key,
    this.size = const Size(48, 48),
    this.borderRadius = 16,
    this.gradient,
    this.backgroundColor,
    this.backgroundOpacity = 0.22,
    this.borderColor,
    this.borderWidth = 1,
    this.borderOpacity = 0.55,
    this.showShadow = true,
    this.shadowColor,
    this.shadowBlur = 12,
    this.shadowOffset = const Offset(0, 1),
    this.shadowOpacity = 0.1,
    required this.content,
    this.hasSize = true,
    this.padding,
    // tap
    this.onTap,
    this.onLongPress,
    // pressed overrides
    this.pressedBackgroundColor,
    this.pressedBackgroundOpacity,
    this.pressedBorderColor,
    this.pressedBorderOpacity,
    this.pressedBorderWidth,
    this.pressedShadowColor,
    this.pressedShadowOpacity,
    this.pressedShadowBlur,
    this.pressedGradient,
    this.pressedScale = 0.96,
    // animation
    this.animationDuration = const Duration(milliseconds: 120),
    this.animationCurve = Curves.easeInOut,
  });

  @override
  State<MainCard> createState() => _MainCardState();
}

class _MainCardState extends State<MainCard> {
  bool _isPressed = false;

  // ── Resolved helpers ───────────────────────────────────────

  Color get _bgColor {
    final base = _isPressed ? (widget.pressedBackgroundColor ?? widget.backgroundColor ?? Colors.white) : (widget.backgroundColor ?? Colors.white);
    final opacity = _isPressed ? (widget.pressedBackgroundOpacity ?? widget.backgroundOpacity) : widget.backgroundOpacity;
    return base.withValues(alpha: opacity);
  }

  Color get _borderColor {
    final base = _isPressed ? (widget.pressedBorderColor ?? widget.borderColor ?? Colors.white) : (widget.borderColor ?? Colors.white);
    final opacity = _isPressed ? (widget.pressedBorderOpacity ?? widget.borderOpacity) : widget.borderOpacity;
    return base.withValues(alpha: opacity);
  }

  double get _borderWidth => _isPressed ? (widget.pressedBorderWidth ?? widget.borderWidth) : widget.borderWidth;

  Color get _shadowColor {
    final base = _isPressed ? (widget.pressedShadowColor ?? widget.shadowColor ?? Colors.indigo) : (widget.shadowColor ?? Colors.indigo);
    final opacity = _isPressed ? (widget.pressedShadowOpacity ?? widget.shadowOpacity) : widget.shadowOpacity;
    return base.withValues(alpha: opacity);
  }

  double get _shadowBlur => _isPressed ? (widget.pressedShadowBlur ?? widget.shadowBlur) : widget.shadowBlur;

  Gradient? get _gradient => _isPressed ? (widget.pressedGradient ?? widget.gradient) : widget.gradient;

  // ── Gesture handlers ───────────────────────────────────────

  void _onTapDown(TapDownDetails _) => _setPressed(true);
  void _onTapUp(TapUpDetails _) => _setPressed(false);
  void _onTapCancel() => _setPressed(false);

  void _setPressed(bool value) {
    if (!mounted) return;
    setState(() => _isPressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final bool interactive = widget.onTap != null || widget.onLongPress != null;

    Widget card = AnimatedContainer(
      padding: widget.padding,
      duration: widget.animationDuration,
      curve: widget.animationCurve,
      width: widget.hasSize == true ? widget.size.width : null,
      height: widget.hasSize == true ? widget.size.height : null,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        color: _gradient == null ? _bgColor : null,
        gradient: _gradient,
        border: Border.all(color: _borderColor, width: _borderWidth),
        boxShadow: widget.showShadow
            ? [
                BoxShadow(
                  color: _shadowColor,
                  blurRadius: _shadowBlur,
                  offset: widget.shadowOffset,
                ),
              ]
            : null,
      ),
      child: Center(child: widget.content),
    );

    if (!interactive) return card;

    return GestureDetector(
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedScale(
        scale: _isPressed ? widget.pressedScale : 1.0,
        duration: widget.animationDuration,
        curve: widget.animationCurve,
        child: card,
      ),
    );
  }
}
