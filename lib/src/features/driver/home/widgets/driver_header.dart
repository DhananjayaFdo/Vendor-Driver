import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';

class DriverHeaderWidget extends StatelessWidget {
  final String fullName;
  final String vehiclePlate;
  final String status; // available | on_job | offline

  const DriverHeaderWidget({
    super.key,
    required this.fullName,
    required this.vehiclePlate,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // ── Initials avatar ────────────────────────────────────────────────
        _InitialsAvatar(name: fullName, size: 46),
        const SizedBox(width: 12),

        // ── Name + plate ───────────────────────────────────────────────────
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                fullName,
                style: context.textStyleLarge?.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w800,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  const Icon(Icons.directions_car_rounded, size: 12, color: Colors.white70),
                  const SizedBox(width: 4),
                  Text(
                    vehiclePlate,
                    style: context.textStyleXtraSmall?.copyWith(
                      color: Colors.white70,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // ── Status pill ────────────────────────────────────────────────────
        _StatusPill(status: status),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Initials avatar
// ─────────────────────────────────────────────────────────────────────────────

class _InitialsAvatar extends StatelessWidget {
  final String name;
  final double size;

  const _InitialsAvatar({required this.name, required this.size});

  String get _initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    if (parts[0].isNotEmpty) return parts[0][0].toUpperCase();
    return '?';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: .22),
        border: Border.all(color: Colors.white.withValues(alpha: .55), width: 2),
      ),
      alignment: Alignment.center,
      child: Text(
        _initials,
        style: TextStyle(
          color: AppColors.white,
          fontWeight: FontWeight.w800,
          fontSize: size * 0.35,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Status pill badge
// ─────────────────────────────────────────────────────────────────────────────

class _StatusPill extends StatelessWidget {
  final String status;

  const _StatusPill({required this.status});

  ({Color bg, Color text, String label, IconData icon}) get _config {
    switch (status) {
      case 'available':
        return (
          bg: AppColors.green.withValues(alpha: .18),
          text: AppColors.green,
          label: 'Available',
          icon: Icons.circle,
        );
      case 'on_job':
        return (
          bg: AppColors.orange.withValues(alpha: .18),
          text: AppColors.orange,
          label: 'On Job',
          icon: Icons.circle,
        );
      default:
        return (
          bg: Colors.white.withValues(alpha: .15),
          text: Colors.white70,
          label: 'Offline',
          icon: Icons.circle_outlined,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cfg = _config;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: cfg.bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cfg.text.withValues(alpha: .35), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 6, color: cfg.text),
          const SizedBox(width: 5),
          Text(
            cfg.label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: cfg.text,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}
