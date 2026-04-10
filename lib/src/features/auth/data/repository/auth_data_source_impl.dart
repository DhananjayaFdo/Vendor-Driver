import 'package:laundry_driver/src/core/models/models.dart';
import 'package:laundry_driver/src/core/network/network.dart';
import 'package:laundry_driver/src/features/auth/data/source/remote/auth_remote_data_source.dart';
import 'package:laundry_driver/src/features/auth/domain/repository/auth_repository.dart';
import 'package:laundry_driver/src/features/entities.dart';

class AuthDataSourceImpl implements AuthRepository {
  final AuthRemoteDataSource source;
  AuthDataSourceImpl({required this.source});

  @override
  Future<ApiResponse<String?>> login({required String phoneNumber}) async => networkTryCatchHandler(
    request: () => source.login(phoneNumber: phoneNumber),
    printMsg: "LOGIN",
  );

  @override
  Future<ApiResponse<LoginEntity>> verifyOtp({
    required String phoneNumber,
    required String otp,
  }) async => networkTryCatchHandler(
    request: () => source.verifyOtp(phoneNumber: phoneNumber, otp: otp),
    printMsg: "VERIFY OTP",
  );

  // @override
  // Future<ApiResponse<RegisterEntity>> register({
  //   required String fullName,
  //   required String phoneNumber,
  //   required String countryCode,
  //   String? referralCode,
  // }) async => networkTryCatchHandler(
  //   request: () => source.register(
  //     fullName: fullName,
  //     phoneNumber: phoneNumber,
  //     countryCode: countryCode,
  //     referalCode: referralCode,
  //   ),
  //   printMsg: "REGISTER",
  // );

  // @override
  // Future<ApiResponse<dynamic>> registerRequestOtp({
  //   required String phoneNumber,
  // }) => networkTryCatchHandler(
  //   request: () => source.registerRequestOtp(
  //     phoneNumber: phoneNumber,
  //   ),
  //   printMsg: "REGISTER REQUEST OTP",
  // );

  // @override
  // Future<ApiResponse<dynamic>> registerVerifyOtp({
  //   required String phoneNumber,
  //   required String otp,
  // }) => networkTryCatchHandler(
  //   request: () => source.registerVerifyOtp(
  //     phoneNumber: phoneNumber,
  //     otp: otp,
  //   ),
  //   printMsg: "REGISTER VERIFY OTP",
  // );

  // @override
  // Future<ApiResponse<dynamic>> registerResendOtp({
  //   required String phoneNumber,
  // }) => networkTryCatchHandler(
  //   request: () => source.registerResendOtp(
  //     phoneNumber: phoneNumber,
  //   ),
  //   printMsg: "REGISTER RESEND OTP",
  // );
}
