import 'package:flutter/widgets.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';

enum ApiResponseStatus { initial, loading, success, tokenExpire, connectionFailure, failure }

enum AuthLoginState { initial, loading, success, passwordDoesNotMatch, userNotFound, connectionFailure, failed }

enum VerifyOtpState { initial, loading, success, expired, invalid, resendOtpLoading, resendOtpSuccess, resendOtpFailed, failed }

enum AlertType { success, error, warning, info, custom, default_ }

enum UnitTypes {
  perItem("per_item", "☑️"),
  perKg("per_kg", "⚖️"),
  perSize("per_unit_size", "📐")
  ;

  const UnitTypes(this.label, this.icon);

  final String label;
  final String icon;
  String get title => label.split("_").map((e) => e.capitalize()).join(" ");

  factory UnitTypes.fromString(String label) {
    return UnitTypes.values.firstWhere((e) => e.label == label, orElse: () => UnitTypes.perItem);
  }
}

enum OrderStatus {
  all("ALL", AppColors.primary, ""),
  pending("PENDING", AppColors.orange, "⏳"),
  vendorAccepted("VENDOR_ACCEPTED", AppColors.green, "✅"),
  driverConfirmed("DRIVER_CONFIRMED", AppColors.primaryLight, "🚗"),
  pickedUp("PICKED_UP", AppColors.primaryLight, "📦"),
  atVendor("AT_VENDOR", AppColors.primary, "🏪"),
  paymentHold("PAYMENT_HOLD", AppColors.amber, "💳"),
  processing("PROCESSING", AppColors.primaryLight, "🔄"),
  ready("READY", AppColors.green, "✅"),
  outForDelivery("OUT_FOR_DELIVERY", AppColors.green, "🚚"),
  delivered("DELIVERED", AppColors.primaryLight, "🏠"),
  cancelled("CANCELLED", AppColors.red, "❌"),
  returnInTransit("RETURN_IN_TRANSIT", AppColors.orange, "↩️"),
  returned("RETURNED", AppColors.red, "🔙")
  ;

  const OrderStatus(this.label, this.color, this.emoji);

  factory OrderStatus.fromString(String label) {
    return OrderStatus.values.firstWhere((e) => e.label == label.toUpperCase(), orElse: () => OrderStatus.pending);
  }

  final String label;
  final Color color;
  final String emoji;

  String get title => label.split('_').map((e) => e.capitalize()).join(' ');

  /// Whether the vendor has any action to take on this status
  bool get isTerminal => this == delivered || this == cancelled || this == returned;

  /// Whether this order is currently with the vendor (washable states)
  bool get isAtVendor => this == atVendor || this == paymentHold || this == processing || this == ready;
}

enum ServiceStatus {
  draft("draft", AppColors.amber),
  active("active", AppColors.green),
  paused("paused", AppColors.red),
  archived("archived", AppColors.warning)
  ;

  const ServiceStatus(this.label, this.color);

  final String label;
  final Color color;
  String get title => label.split("_").map((e) => e.capitalize()).join(" ");

  factory ServiceStatus.fromString(String label) {
    return ServiceStatus.values.firstWhere((e) => e.label == label.toLowerCase(), orElse: () => ServiceStatus.draft);
  }
}
