import 'package:laundry_driver/src/core/models/models.dart';
import 'package:laundry_driver/src/features/auth/domain/repository/auth_repository.dart';
import 'package:laundry_driver/src/features/entities.dart';

class AuthUsecase {
  final AuthRepository authRepository;
  AuthUsecase({required this.authRepository});

  Future<ApiResponse<String?>> login({required String phoneNumber}) => authRepository.login(phoneNumber: phoneNumber);

  Future<ApiResponse<LoginEntity>> verifyOtp({
    required String phoneNumber,
    required String otp,
  }) => authRepository.verifyOtp(
    phoneNumber: phoneNumber,
    otp: otp,
  );

  // Future<ApiResponse<RegisterEntity>> register({
  //   required String fullName,
  //   required String phoneNumber,
  //   required String countryCode,
  //   String? referralCode,
  // }) => authRepository.register(
  //   fullName: fullName,
  //   phoneNumber: phoneNumber,
  //   countryCode: countryCode,
  //   referralCode: referralCode,
  // );

  // Future<ApiResponse> registerRequestOtp({
  //   required String phoneNumber,
  // }) => authRepository.registerRequestOtp(
  //   phoneNumber: phoneNumber,
  // );

  // Future<ApiResponse> registerVerifyOtp({
  //   required String phoneNumber,
  //   required String otp,
  // }) => authRepository.registerVerifyOtp(
  //   phoneNumber: phoneNumber,
  //   otp: otp,
  // );

  // Future<ApiResponse> registerResendOtp({
  //   required String phoneNumber,
  // }) => authRepository.registerResendOtp(
  //   phoneNumber: phoneNumber,
  // );
}
