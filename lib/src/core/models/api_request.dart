import 'package:laundry_driver/src/core/constants/constants.dart';
import 'package:laundry_driver/src/core/models/models.dart';

class ApiRequestBodies extends Params {
  final String? email;
  final String? password;
  final String? phoneNumber;
  final String? fullName;
  final String? code;
  final String? refresToken;
  final String? otp;
  final String? countryCode;
  final String? referalCode;

  const ApiRequestBodies({
    this.email,
    this.password,
    this.phoneNumber,
    this.fullName,
    this.code,
    this.refresToken,
    this.otp,
    this.countryCode,
    this.referalCode,
  });

  factory ApiRequestBodies.login({
    required String phoneNumber,
  }) {
    return ApiRequestBodies(
      phoneNumber: phoneNumber,
    );
  }

  factory ApiRequestBodies.verifyOtp({required String phoneNumber, required String otp}) {
    return ApiRequestBodies(phoneNumber: phoneNumber, otp: otp);
  }

  factory ApiRequestBodies.registry({
    required String fullName,
    required String phoneNumber,
    required String countryCode,
    String? referralCode,
  }) {
    return ApiRequestBodies(
      fullName: fullName,
      phoneNumber: phoneNumber,
      countryCode: countryCode,
      referalCode: referralCode,
    );
  }

  factory ApiRequestBodies.registerRequestOtp({
    required String phoneNumber,
  }) {
    return ApiRequestBodies(
      phoneNumber: phoneNumber,
    );
  }

  factory ApiRequestBodies.registerVerifyOtp({
    required String phoneNumber,
    required String otp,
  }) {
    return ApiRequestBodies(
      phoneNumber: phoneNumber,
      otp: otp,
    );
  }

  Map<String, dynamic> toJson() => {
    if (email != null) Queries.email: email,
    if (password != null) Queries.password: password,
    if (phoneNumber != null) Queries.phoneNumber: phoneNumber,
    if (fullName != null) Queries.fullName: fullName,
    if (code != null) Queries.code: code,
    if (otp != null) Queries.otp: otp,
    if (refresToken != null) Queries.refreshToken: refresToken,
    if (countryCode != null) Queries.countryCode: countryCode,
    if (referalCode != null) Queries.referralCode: referalCode,
  };
}
