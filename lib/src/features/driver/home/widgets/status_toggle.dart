import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';

class StatusToggleWidget extends StatelessWidget {
  final String current;
  final ValueChanged<String> onChanged;

  const StatusToggleWidget({
    super.key,
    required this.current,
    required this.onChanged,
  });

  static const _options = [
    _ToggleOption(value: 'available', label: 'Available', icon: Icons.check_circle_rounded, color: AppColors.green),
    _ToggleOption(value: 'on_job', label: 'On Job', icon: Icons.local_shipping_rounded, color: AppColors.orange),
    _ToggleOption(value: 'offline', label: 'Offline', icon: Icons.power_settings_new_rounded, color: AppColors.grey60),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.grey20,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.grey30, width: 1),
      ),
      child: Row(
        children: _options.map((opt) {
          final isSelected = current == opt.value;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(opt.value),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: opt.color.withValues(alpha: .15),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedScale(
                      scale: isSelected ? 1.0 : 0.85,
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        opt.icon,
                        size: 18,
                        color: isSelected ? opt.color : AppColors.grey50,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      opt.label,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isSelected ? opt.color : AppColors.grey60,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _ToggleOption {
  final String value;
  final String label;
  final IconData icon;
  final Color color;

  const _ToggleOption({
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
  });
}
