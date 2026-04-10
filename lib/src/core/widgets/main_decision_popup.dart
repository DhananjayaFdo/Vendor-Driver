// ignore_for_file: unused_element_parameter, unused_field

import 'package:flutter/material.dart';
import 'package:flutter_main_button/flutter_main_button.dart';
import 'package:go_router/go_router.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';

class MainDecisionPopup extends StatelessWidget {
  final String title;
  final String? message;
  final String cancelText;
  final String confirmText;
  final VoidCallback? onCancel;
  final VoidCallback? onConfirm;
  final Color? confirmColor;
  final Color? cancelColor;
  final IconData? icon;
  final Color? iconColor;
  final String? emoji;
  final _PopupType _type;

  const MainDecisionPopup({super.key, required this.title, this.message, this.cancelText = 'Cancel', this.confirmText = 'Confirm', this.onCancel, this.onConfirm, this.confirmColor, this.cancelColor, this.icon, this.iconColor, this.emoji}) : _type = _PopupType.custom;

  const MainDecisionPopup._typed({super.key, required this.title, this.message, required this.cancelText, required this.confirmText, this.onCancel, this.onConfirm, this.confirmColor, this.cancelColor, this.icon, this.iconColor, this.emoji, required _PopupType type}) : _type = type;

  // ── Convenience constructors ───────────────────────────────────────────────

  factory MainDecisionPopup.danger({Key? key, required String title, String? message, String cancelText = 'Cancel', String confirmText = 'Delete', VoidCallback? onCancel, VoidCallback? onConfirm}) =>
      MainDecisionPopup._typed(key: key, title: title, message: message, cancelText: cancelText, confirmText: confirmText, onCancel: onCancel, onConfirm: onConfirm, icon: Icons.delete_outline_rounded, iconColor: AppColors.red, confirmColor: AppColors.red, type: _PopupType.danger);

  factory MainDecisionPopup.warning({Key? key, required String title, String? message, String cancelText = 'Cancel', String confirmText = 'Proceed', VoidCallback? onCancel, VoidCallback? onConfirm}) =>
      MainDecisionPopup._typed(key: key, title: title, message: message, cancelText: cancelText, confirmText: confirmText, onCancel: onCancel, onConfirm: onConfirm, icon: Icons.warning_amber_rounded, iconColor: AppColors.amber, confirmColor: AppColors.amber, type: _PopupType.warning);

  factory MainDecisionPopup.success({Key? key, required String title, String? message, String cancelText = 'Cancel', String confirmText = 'Confirm', VoidCallback? onCancel, VoidCallback? onConfirm}) =>
      MainDecisionPopup._typed(key: key, title: title, message: message, cancelText: cancelText, confirmText: confirmText, onCancel: onCancel, onConfirm: onConfirm, icon: Icons.check_circle_outline_rounded, iconColor: AppColors.green, confirmColor: AppColors.green, type: _PopupType.success);

  // ── Static show helpers ────────────────────────────────────────────────────

  static Future<bool?> show(BuildContext context, {required String title, String? message, String cancelText = 'Cancel', String confirmText = 'Confirm', VoidCallback? onCancel, VoidCallback? onConfirm, Color? confirmColor, Color? cancelColor, IconData? icon, Color? iconColor, String? emoji}) => showDialog<bool>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: .5),
    builder: (_) => MainDecisionPopup(title: title, message: message, cancelText: cancelText, confirmText: confirmText, onCancel: onCancel, onConfirm: onConfirm, confirmColor: confirmColor, cancelColor: cancelColor, icon: icon, iconColor: iconColor, emoji: emoji),
  );

  static Future<bool?> showDanger(BuildContext context, {required String title, String? message, String cancelText = 'Cancel', String confirmText = 'Delete', VoidCallback? onCancel, VoidCallback? onConfirm}) => showDialog<bool>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: .5),
    builder: (_) => MainDecisionPopup.danger(title: title, message: message, cancelText: cancelText, confirmText: confirmText, onCancel: onCancel, onConfirm: onConfirm),
  );

  static Future<bool?> showWarning(BuildContext context, {required String title, String? message, String cancelText = 'Cancel', String confirmText = 'Proceed', VoidCallback? onCancel, VoidCallback? onConfirm}) => showDialog<bool>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: .5),
    builder: (_) => MainDecisionPopup.warning(title: title, message: message, cancelText: cancelText, confirmText: confirmText, onCancel: onCancel, onConfirm: onConfirm),
  );

  static Future<bool?> showSuccess(BuildContext context, {required String title, String? message, String cancelText = 'Cancel', String confirmText = 'Confirm', VoidCallback? onCancel, VoidCallback? onConfirm}) => showDialog<bool>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: .5),
    builder: (_) => MainDecisionPopup.success(title: title, message: message, cancelText: cancelText, confirmText: confirmText, onCancel: onCancel, onConfirm: onConfirm),
  );

  // ── Resolved helpers ───────────────────────────────────────────────────────

  Color get _resolvedIconColor => iconColor ?? AppColors.primary;

  Color get _resolvedConfirmColor => confirmColor ?? AppColors.primary;

  Color get _resolvedConfirmTextColor => Colors.white;

  Color get _resolvedCancelColor => cancelColor ?? AppColors.cardGray;

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(color: _resolvedIconColor.withValues(alpha: .12), blurRadius: 40, offset: const Offset(0, 12)),
            BoxShadow(color: Colors.black.withValues(alpha: .06), blurRadius: 20, offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Colored top bar ──────────────────────────────────────────
            Container(
              height: 5,
              decoration: BoxDecoration(
                color: _resolvedIconColor,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(28, 24, 28, 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ── Icon / Emoji ─────────────────────────────────────
                  if (emoji != null) ...[
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: _resolvedIconColor.withValues(alpha: .08),
                        shape: BoxShape.circle,
                        border: Border.all(color: _resolvedIconColor.withValues(alpha: .18), width: 1.5),
                      ),
                      child: Center(child: Text(emoji!, style: const TextStyle(fontSize: 28))),
                    ),
                    const SizedBox(height: 18),
                  ] else if (icon != null) ...[
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: _resolvedIconColor.withValues(alpha: .08),
                        shape: BoxShape.circle,
                        border: Border.all(color: _resolvedIconColor.withValues(alpha: .18), width: 1.5),
                      ),
                      child: Icon(icon, color: _resolvedIconColor, size: 30),
                    ),
                    const SizedBox(height: 18),
                  ],

                  // ── Title ────────────────────────────────────────────
                  Text(
                    title,
                    style: context.textStyleH5?.copyWith(fontWeight: FontWeight.w900, color: AppColors.text, letterSpacing: -0.3),
                    textAlign: TextAlign.center,
                  ),

                  // ── Message ──────────────────────────────────────────
                  if (message != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      message!,
                      style: context.textStyleMedium?.copyWith(color: AppColors.muted, height: 1.57),
                      textAlign: TextAlign.center,
                    ),
                  ],

                  const SizedBox(height: 28),

                  // ── Divider ──────────────────────────────────────────
                  const Divider(color: AppColors.border, height: 1),
                  const SizedBox(height: 20),

                  // ── Buttons ──────────────────────────────────────────
                  MainButton.dual(
                    height: 50,
                    text: cancelText,
                    backgroundColor: _resolvedCancelColor,
                    textColor: AppColors.grey90,
                    onPressed: onCancel ?? () => Navigator.of(context).pop(false),
                    secondText: confirmText,
                    secondBackgroundColor: _resolvedConfirmColor,
                    secondTextColor: _resolvedConfirmTextColor,
                    secondOnPressed: onConfirm != null
                        ? () {
                            context.pop();
                            onConfirm!();
                          }
                        : () => Navigator.of(context).pop(true),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum _PopupType { custom, danger, warning, success }
