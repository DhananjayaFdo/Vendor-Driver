import 'package:dio/dio.dart';
import 'package:laundry_driver/src/core/constants/constants.dart';
import 'package:laundry_driver/src/core/models/models.dart';
import 'package:laundry_driver/src/core/network/network.dart';
import 'package:laundry_driver/src/features/entities.dart';

class AuthRemoteDataSource {
  final DioService _dio;

  AuthRemoteDataSource({DioService? dio}) : _dio = dio ?? DioService.instance;

  Future<ApiResponse<String?>> login({required String phoneNumber}) async {
    final requestBody = ApiRequestBodies.login(
      phoneNumber: phoneNumber,
    ).toJson();

    Response response = await _dio.post(
      Apis.driverReqOTP,
      data: requestBody,
      baseOptionType: BaseOptionType.auth,
    );

    return ApiResponse<String?>.fromJson(
      response: response.data,
      dataKey: Queries.otp,
      toData: (data) => data?.toString(),
    );
  }

  Future<ApiResponse<LoginEntity>> verifyOtp({
    required String phoneNumber,
    required String otp,
  }) async {
    final requestBody = ApiRequestBodies.verifyOtp(
      phoneNumber: phoneNumber,
      otp: otp,
    ).toJson();

    Response response = await _dio.post(
      Apis.verifyOtp,
      data: requestBody,
      baseOptionType: BaseOptionType.auth,
    );

    return ApiResponse<LoginEntity>.fromJson(
      response: response.data,
      toData: (data) => LoginEntity.fromJson(data),
    );
  }

  // Future<ApiResponse<RegisterEntity>> register({
  //   required String fullName,
  //   required String phoneNumber,
  //   required String countryCode,
  //   String? referalCode,
  // }) async {
  //   final requestBody = ApiRequestBodies.registry(
  //     fullName: fullName,
  //     phoneNumber: phoneNumber,
  //     countryCode: countryCode,
  //     referralCode: referalCode,
  //   ).toJson();

  //   Response response = await _dio.post(
  //     Apis.customerRegister,
  //     data: requestBody,
  //     baseOptionType: BaseOptionType.auth,
  //   );

  //   return ApiResponse<RegisterEntity>.fromJson(
  //     response: response.data,
  //     toData: (data) => RegisterEntity.fromJson(data),
  //   );
  // }

  // Future<ApiResponse<dynamic>> registerRequestOtp({required String phoneNumber}) async {
  //   final requestBody = ApiRequestBodies.registerRequestOtp(
  //     phoneNumber: phoneNumber,
  //   ).toJson();

  //   Response response = await _dio.post(
  //     Apis.registerRequestOtp,
  //     data: requestBody,
  //     baseOptionType: BaseOptionType.auth,
  //   );

  //   return ApiResponse.fromJson(
  //     response: response.data,
  //     toData: (data) => data,
  //   );
  // }

  // Future<ApiResponse> registerVerifyOtp({required String phoneNumber, required String otp}) async {
  //   final requestBody = ApiRequestBodies.registerVerifyOtp(
  //     phoneNumber: phoneNumber,
  //     otp: otp,
  //   ).toJson();

  //   Response response = await _dio.post(
  //     Apis.registerVerifyOtp,
  //     data: requestBody,
  //     baseOptionType: BaseOptionType.auth,
  //   );

  //   return ApiResponse.fromJson(
  //     response: response.data,
  //     toData: (data) => data,
  //   );
  // }

  // Future<ApiResponse<dynamic>> registerResendOtp({required String phoneNumber}) async {
  //   final requestBody = ApiRequestBodies.registerRequestOtp(
  //     phoneNumber: phoneNumber,
  //   ).toJson();

  //   Response response = await _dio.post(
  //     Apis.registerResendOtp,
  //     data: requestBody,
  //     baseOptionType: BaseOptionType.auth,
  //   );

  //   return ApiResponse.fromJson(
  //     response: response.data,
  //     toData: (data) => data,
  //   );
  // }
}
