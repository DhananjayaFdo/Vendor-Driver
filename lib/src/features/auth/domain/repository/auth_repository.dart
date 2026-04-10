import 'package:laundry_driver/src/core/models/models.dart';
import 'package:laundry_driver/src/features/entities.dart';

abstract class AuthRepository {
  Future<ApiResponse<String?>> login({required String phoneNumber});

  Future<ApiResponse<LoginEntity>> verifyOtp({
    required String phoneNumber,
    required String otp,
  });

  // Future<ApiResponse<RegisterEntity>> register({
  //   required String fullName,
  //   required String phoneNumber,
  //   required String countryCode,
  //   String? referralCode,
  // });

  // Future<ApiResponse> registerRequestOtp({
  //   required String phoneNumber,
  // });

  // Future<ApiResponse> registerVerifyOtp({
  //   required String phoneNumber,
  //   required String otp,
  // });

  // Future<ApiResponse> registerResendOtp({
  //   required String phoneNumber,
  // });
}
