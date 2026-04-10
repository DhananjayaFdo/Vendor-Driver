import 'package:flutter/material.dart';
import 'package:laundry_driver/src/core/widgets/widgets.dart';

class MainIconBtn extends StatelessWidget {
  // ── Size ────────────────────────────────────────────────────────────────────
  final double size;
  final double borderRadius;

  // ── Icon / content ──────────────────────────────────────────────────────────
  final String? emoji;
  final IconData? icon;
  final Widget? child;
  final double iconSize;
  final Color iconColor;

  // ── Colors ──────────────────────────────────────────────────────────────────
  final Color? backgroundColor;
  final Gradient? gradient;
  final double backgroundOpacity;

  // ── Border ──────────────────────────────────────────────────────────────────
  final Color? borderColor;
  final double borderWidth;
  final double borderOpacity;

  // ── Shadow ──────────────────────────────────────────────────────────────────
  final Color? shadowColor;
  final double shadowBlur;
  final Offset shadowOffset;
  final double shadowOpacity;
  final bool showShadow;

  // ── Badge ───────────────────────────────────────────────────────────────────
  final String? badgeText;
  final Color badgeColor;
  final Color badgeTextColor;
  final bool showBadgeDot; // simple dot badge, no text

  // ── Interaction ─────────────────────────────────────────────────────────────
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool disabled;

  const MainIconBtn({
    super.key,
    // size
    this.size = 55,
    this.borderRadius = 20,
    // content
    this.emoji,
    this.icon,
    this.child,
    this.iconSize = 28,
    this.iconColor = Colors.white,
    // colors
    this.backgroundColor,
    this.gradient,
    this.backgroundOpacity = 0.22,
    // border
    this.borderColor,
    this.borderWidth = 2.5,
    this.borderOpacity = 0.55,
    // shadow
    this.shadowColor,
    this.shadowBlur = 16,
    this.shadowOffset = const Offset(0, 6),
    this.shadowOpacity = 0.1,
    this.showShadow = true,
    // badge
    this.badgeText,
    this.badgeColor = const Color(0xFFFF1744),
    this.badgeTextColor = Colors.white,
    this.showBadgeDot = false,
    // interaction
    this.onTap,
    this.onLongPress,
    this.disabled = false,
  }) : assert(emoji != null || icon != null || child != null, 'Provide at least one of: emoji, icon, or child.');

  @override
  Widget build(BuildContext context) {
    final effectiveBg = (backgroundColor ?? Colors.white).withValues(alpha: backgroundOpacity);

    final effectiveBorder = (borderColor ?? Colors.white).withValues(alpha: borderOpacity);

    final effectiveShadow = (shadowColor ?? Colors.black).withValues(alpha: shadowOpacity);

    Widget content = _buildIcon();

    // Wrap in sized + decorated container
    Widget button = GestureDetector(
      onTap: onTap,
      child: MainCard(content: content, size: Size(size, size), borderRadius: borderRadius, gradient: gradient, backgroundColor: effectiveBg, borderColor: effectiveBorder, borderWidth: borderWidth, showShadow: showShadow, shadowColor: effectiveShadow, shadowBlur: shadowBlur, shadowOffset: shadowOffset, shadowOpacity: shadowOpacity),
    );

    // Badge overlay
    if (badgeText != null || showBadgeDot) {
      button = Stack(
        clipBehavior: Clip.none,
        children: [
          button,
          Positioned(
            top: -4,
            right: -4,
            child: _Badge(text: badgeText, color: badgeColor, textColor: badgeTextColor, isDot: showBadgeDot),
          ),
        ],
      );
    }

    // Tap / disabled wrapper
    if (onTap != null || onLongPress != null) {
      button = GestureDetector(
        onTap: disabled ? null : onTap,
        onLongPress: disabled ? null : onLongPress,
        child: AnimatedOpacity(
          opacity: disabled ? 0.45 : 1.0,
          duration: const Duration(milliseconds: 200),
          child: _TapScale(child: button),
        ),
      );
    }

    return button;
  }

  Widget _buildIcon() {
    if (child != null) return child!;
    if (icon != null) {
      return Icon(icon, size: iconSize, color: iconColor);
    }
    return Text(emoji!, style: TextStyle(fontSize: iconSize));
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Badge widget
// ─────────────────────────────────────────────────────────────────────────────
class _Badge extends StatelessWidget {
  final String? text;
  final Color color;
  final Color textColor;
  final bool isDot;

  const _Badge({this.text, required this.color, required this.textColor, required this.isDot});

  @override
  Widget build(BuildContext context) {
    if (isDot) {
      return Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          border: Border.all(color: Colors.white, width: 1.5),
        ),
      );
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white, width: 1.5),
      ),
      child: Text(
        text!,
        style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: textColor),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Tap scale micro-interaction
// ─────────────────────────────────────────────────────────────────────────────
class _TapScale extends StatefulWidget {
  final Widget child;
  const _TapScale({required this.child});

  @override
  State<_TapScale> createState() => _TapScaleState();
}

class _TapScaleState extends State<_TapScale> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 120), reverseDuration: const Duration(milliseconds: 200));
    _scale = Tween<double>(begin: 1.0, end: 0.88).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) => _ctrl.reverse(),
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(scale: _scale, child: widget.child),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// USAGE EXAMPLES
// ─────────────────────────────────────────────────────────────────────────────

// 1. Default (same as original)
// MainIconBtn(emoji: "🧑")

// 2. With tap callback
// MainIconBtn(
//   emoji: "🧑",
//   onTap: () => print("tapped"),
// )

// 3. Flutter icon instead of emoji
// MainIconBtn(
//   icon: Icons.notifications_rounded,
//   iconColor: Colors.white,
//   iconSize: 24,
//   onTap: () {},
// )

// 4. Gradient background (matches WashWave FAB style)
// MainIconBtn(
//   emoji: "➕",
//   size: 58,
//   borderRadius: 18,
//   gradient: const LinearGradient(
//     colors: [Color(0xFF4FC3F7), Color(0xFF26C6DA)],
//   ),
//   backgroundOpacity: 1.0,
//   shadowColor: Color(0xFF4FC3F7),
//   shadowOpacity: 0.5,
//   shadowBlur: 22,
//   borderColor: Colors.transparent,
//   onTap: () {},
// )

// 5. With badge count
// MainIconBtn(
//   emoji: "🔔",
//   badgeText: "5",
//   badgeColor: Color(0xFFFF1744),
//   onTap: () {},
// )

// 6. With dot badge
// MainIconBtn(
//   icon: Icons.message_rounded,
//   showBadgeDot: true,
//   badgeColor: Color(0xFF26D07C),
//   onTap: () {},
// )

// 7. Solid colored background
// MainIconBtn(
//   emoji: "🛒",
//   backgroundColor: Color(0xFF0288D1),
//   backgroundOpacity: 1.0,
//   borderColor: Colors.transparent,
//   size: 48,
//   borderRadius: 14,
//   onTap: () {},
// )

// 8. Disabled state
// MainIconBtn(
//   emoji: "🧺",
//   disabled: true,
//   onTap: () {},
// )

// 9. Custom child widget
// MainIconBtn(
//   child: SvgPicture.asset('assets/icons/wash.svg', width: 26),
//   size: 52,
//   onTap: () {},
// )

// 10. Small icon button (e.g. in a list tile)
// MainIconBtn(
//   icon: Icons.edit_rounded,
//   size: 38,
//   borderRadius: 11,
//   iconSize: 18,
//   backgroundOpacity: 0.12,
//   showShadow: false,
// )
