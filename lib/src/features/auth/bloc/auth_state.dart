part of 'auth_bloc.dart';

class AuthState {
  final String? otp;
  final String success;
  final String error;

  final bool requestOtpSuccess;
  final bool verifyOtpSuccess;
  final bool resendOtpSuccess;

  final ApiResponseStatus loginStatus;
  final ApiResponseStatus verifyOtpStatus;
  final ApiResponseStatus registerStatus;
  final ApiResponseStatus registerRequestOtpStatus;
  final ApiResponseStatus registerVerifyOtpStatus;
  final ApiResponseStatus registerResendOtpStatus;

  final LoginEntity? loginEntity;
  // final RegisterEntity? registerEntity;

  const AuthState({
    this.otp,
    this.success = "",
    this.error = "",

    this.requestOtpSuccess = false,
    this.verifyOtpSuccess = false,
    this.resendOtpSuccess = false,

    this.loginStatus = ApiResponseStatus.initial,
    this.verifyOtpStatus = ApiResponseStatus.initial,
    this.registerStatus = ApiResponseStatus.initial,
    this.registerRequestOtpStatus = ApiResponseStatus.initial,
    this.registerVerifyOtpStatus = ApiResponseStatus.initial,
    this.registerResendOtpStatus = ApiResponseStatus.initial,

    this.loginEntity,
    // this.registerEntity,
  });

  AuthState copyWithh({
    String? otp,
    String? success,
    String? error,
    bool? requestOtpSuccess,
    bool? verifyOtpSuccess,
    bool? resendOtpSuccess,
    ApiResponseStatus? loginStatus,
    ApiResponseStatus? verifyOtpStatus,
    ApiResponseStatus? registerStatus,
    ApiResponseStatus? registerRequestOtpStatus,
    ApiResponseStatus? registerVerifyOtpStatus,
    ApiResponseStatus? registerResendOtpStatus,
    LoginEntity? loginEntity,
    // RegisterEntity? registerEntity,
  }) => AuthState(
    otp: otp ?? this.otp,
    success: success ?? this.success,
    error: error ?? this.error,

    requestOtpSuccess: requestOtpSuccess ?? this.requestOtpSuccess,
    verifyOtpSuccess: verifyOtpSuccess ?? this.verifyOtpSuccess,
    resendOtpSuccess: resendOtpSuccess ?? this.resendOtpSuccess,

    loginStatus: loginStatus ?? this.loginStatus,
    verifyOtpStatus: verifyOtpStatus ?? this.verifyOtpStatus,
    registerStatus: registerStatus ?? this.registerStatus,
    registerRequestOtpStatus: registerRequestOtpStatus ?? this.registerRequestOtpStatus,
    registerVerifyOtpStatus: registerVerifyOtpStatus ?? this.registerVerifyOtpStatus,
    registerResendOtpStatus: registerResendOtpStatus ?? this.registerResendOtpStatus,

    loginEntity: loginEntity ?? this.loginEntity,
    // registerEntity: registerEntity ?? this.registerEntity,
  );

  bool get isLoginStatusLoading => loginStatus == ApiResponseStatus.loading;
  bool get isVerifyOtpStatusLoading => verifyOtpStatus == ApiResponseStatus.loading;
  bool get isRegisterStatusLoading => registerStatus == ApiResponseStatus.loading;
  bool get isRegisterRequestOtpStatusLoading => registerRequestOtpStatus == ApiResponseStatus.loading;
  bool get isRegisterVerifyOtpStatusLoading => registerVerifyOtpStatus == ApiResponseStatus.loading;
  bool get isRegisterResendOtpStatusLoading => registerResendOtpStatus == ApiResponseStatus.loading;

  bool get isLoginStatusSuccess => loginStatus == ApiResponseStatus.success;
  bool get isVerifyOtpStatusSuccess => verifyOtpStatus == ApiResponseStatus.success;
  bool get isRegisterStatusSuccess => registerStatus == ApiResponseStatus.success;
  bool get isRegisterRequestOtpStatusSuccess => registerRequestOtpStatus == ApiResponseStatus.success;
  bool get isRegisterVerifyOtpStatusSuccess => registerVerifyOtpStatus == ApiResponseStatus.success;
  bool get isRegisterResendOtpStatusSuccess => registerResendOtpStatus == ApiResponseStatus.success;

  bool get isLoginStatusFailure => loginStatus == ApiResponseStatus.failure;
  bool get isVerifyOtpStatusFailure => verifyOtpStatus == ApiResponseStatus.failure;
  bool get isRegisterStatusFailure => registerStatus == ApiResponseStatus.failure;
  bool get isRegisterRequestOtpStatusFailure => registerRequestOtpStatus == ApiResponseStatus.failure;
  bool get isRegisterVerifyOtpStatusFailure => registerVerifyOtpStatus == ApiResponseStatus.failure;
  bool get isRegisterResendOtpStatusFailure => registerResendOtpStatus == ApiResponseStatus.failure;

  bool get stateFilure {
    if (loginStatus == ApiResponseStatus.failure || verifyOtpStatus == ApiResponseStatus.failure || registerStatus == ApiResponseStatus.failure || registerRequestOtpStatus == ApiResponseStatus.failure || registerVerifyOtpStatus == ApiResponseStatus.failure) {
      return true;
    }
    return false;
  }

  bool get isConFailure {
    if (loginStatus == ApiResponseStatus.connectionFailure || verifyOtpStatus == ApiResponseStatus.connectionFailure || registerStatus == ApiResponseStatus.connectionFailure || registerRequestOtpStatus == ApiResponseStatus.connectionFailure || registerVerifyOtpStatus == ApiResponseStatus.connectionFailure) {
      return true;
    }
    return false;
  }

  UserEntity? get user => loginEntity?.user;
  String? get refreshToken => loginEntity?.refreshToken;
  String? get accessToken => loginEntity?.accessToken;
  // RefferelRewardEntity? get refferelReward => registerEntity?.refferelReward;
}
