import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';

enum AlertType { success, error, warning, info, custom, default_ }

class SnackBarAlerts {
  static const Duration _snackBarDisplayDuration = Duration(milliseconds: 4000);

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> show(BuildContext context, {AlertType type = AlertType.default_, required String message, Color? color, IconData? icon, Widget? customLeadingWidget, String? actionLabel, Duration? duration, EdgeInsetsGeometry? margin, void Function()? actionOnTap}) {
    assert((type == AlertType.custom && icon != null && color != null) || type != AlertType.custom);

    Color? kColor;
    IconData? kIcon;

    if (type == AlertType.warning) {
      kIcon = Icons.warning_amber_rounded;
      kColor = AppColors.warning;
    } else if (type == AlertType.info) {
      kColor = AppColors.grey50;
      kIcon = Icons.info_outline_rounded;
    } else if (type == AlertType.error) {
      kColor = AppColors.error;
      kIcon = Icons.error_outline_outlined;
    } else if (type == AlertType.success) {
      kColor = AppColors.success;
      kIcon = Icons.check_circle_outline_rounded;
    } else if (type == AlertType.custom) {
      kColor = color;
      kIcon = icon;
    } else {
      kColor = Colors.white;
    }

    ScaffoldMessenger.maybeOf(context)?.clearSnackBars();

    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        margin: margin ?? const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: duration ?? _snackBarDisplayDuration,
        behavior: SnackBarBehavior.floating,
        content: Row(
          children: [
            if (customLeadingWidget != null) Padding(padding: const EdgeInsets.only(right: 16.0), child: customLeadingWidget),
            if (kIcon != null && customLeadingWidget == null)
              Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Icon(kIcon, color: kColor),
              ),
            Expanded(child: Text(message)),
          ],
        ),
        action: actionLabel == null ? null : SnackBarAction(label: actionLabel, onPressed: actionOnTap ?? () {}, textColor: AppColors.white),
      ),
    );
  }

  // ==================== Auth ====================

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showLoginSuccess(BuildContext context) {
    return show(context, message: 'You have successfully logged in', type: AlertType.success);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showLoginFailed(BuildContext context) {
    return show(context, message: 'User login failed', type: AlertType.error);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showInvalidCredentials(BuildContext context) {
    return show(context, message: 'Invalid email or password', type: AlertType.error);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showRegistrationSuccess(BuildContext context) {
    return show(context, message: 'User successfully registered', type: AlertType.success);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showRegistrationFailed(BuildContext context) {
    return show(context, message: 'User registration failed', type: AlertType.error);
  }

  // ==================== OTP ====================

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showOtpSendSuccess(BuildContext context) {
    return show(context, message: 'OTP sent to your email', type: AlertType.success);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showOtpSendFailed(BuildContext context) {
    return show(context, message: 'OTP send failed', type: AlertType.error);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showOtpVerifySuccess(BuildContext context) {
    return show(context, message: 'OTP verified successfully', type: AlertType.success);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showOtpVerifyExpired(BuildContext context) {
    return show(context, message: 'Entered OTP has expired', type: AlertType.error);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showOtpVerifyInvalid(BuildContext context) {
    return show(context, message: 'Entered OTP is invalid', type: AlertType.error);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showOtpVerifyFailed(BuildContext context) {
    return show(context, message: 'OTP verification failed', type: AlertType.error);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showEnterValidOtp(BuildContext context) {
    return show(context, message: 'Enter a valid PIN', type: AlertType.warning);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showOtpCustomFail(BuildContext context, String message) {
    return show(context, message: message, type: AlertType.error);
  }

  // ==================== Password ====================

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showPasswordResetSuccess(BuildContext context) {
    return show(context, message: 'Password reset successful', type: AlertType.success);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showPasswordResetFailed(BuildContext context) {
    return show(context, message: 'Password reset failed', type: AlertType.error);
  }

  // ==================== Session ====================

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showTokenExpired(BuildContext context) {
    return show(context, message: 'Something went wrong, try to restart the app', type: AlertType.error);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showTryToReLogin(BuildContext context) {
    return show(context, message: 'Please try to login again', type: AlertType.error);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showAuthMethodNotAvailable(BuildContext context, String method) {
    return show(context, message: '$method auth method not currently available', type: AlertType.warning);
  }

  // ==================== Connection ====================

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showNoConnection(BuildContext context) {
    return show(context, message: 'Check your connection and try again', type: AlertType.warning);
  }

  // ==================== User ====================

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showNoEmailFound(BuildContext context) {
    return show(context, message: 'User email does not exist!', type: AlertType.error);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showTakeBreakSuccess(BuildContext context) {
    return show(context, message: 'Take a break status changed successfully', type: AlertType.success);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showTakeBreakFailed(BuildContext context) {
    return show(context, message: 'Take a break status change failed', type: AlertType.error);
  }

  // ==================== Payment ====================

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSelectPaymentType(BuildContext context) {
    return show(context, message: 'Select payment method to continue', type: AlertType.warning);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSelectDonateAmount(BuildContext context) {
    return show(context, message: 'Enter or select donation amount to continue', type: AlertType.warning);
  }

  // ==================== Ticket ====================

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showTicketListFetchFailed(BuildContext context) {
    return show(context, message: 'Failed to fetch tickets', type: AlertType.error);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showTicketListFetchSuccess(BuildContext context) {
    return show(context, message: 'Tickets fetched successfully', type: AlertType.success);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showTicketBookingSuccess(BuildContext context) {
    return show(context, message: 'Ticket booking successful', type: AlertType.success);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showTicketBookingFailed(BuildContext context) {
    return show(context, message: 'Ticket booking failed', type: AlertType.error);
  }

  // ==================== Printing ====================

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showTicketPrintingTestSuccess(BuildContext context) {
    return show(context, message: 'Ticket printing test successful', type: AlertType.success);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showTicketPrintingTestFailed(BuildContext context) {
    return show(context, message: 'Ticket printing test failed', type: AlertType.error);
  }

  // ==================== Supplier ====================

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSupplierCreateSuccess(BuildContext context) {
    return show(context, message: 'Supplier created successfully', type: AlertType.success);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSupplierCreateFailed(BuildContext context, String message) {
    return show(context, message: message, type: AlertType.error);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSupplierUpdateSuccess(BuildContext context) {
    return show(context, message: 'Supplier updated successfully', type: AlertType.success);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSupplierDeleteSuccess(BuildContext context) {
    return show(context, message: 'Supplier deleted successfully', type: AlertType.success);
  }

  // ==================== Generic ====================

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSuccess(BuildContext context, String message) {
    return show(context, message: message, type: AlertType.success);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showError(BuildContext context, String message) {
    return show(context, message: message, type: AlertType.error);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showWarning(BuildContext context, String message) {
    return show(context, message: message, type: AlertType.warning);
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showInfo(BuildContext context, String message) {
    return show(context, message: message, type: AlertType.info);
  }
}
