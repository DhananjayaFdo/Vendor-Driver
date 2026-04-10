part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

class LoginEvent extends AuthEvent {
  final String phoneNumber;
  LoginEvent({required this.phoneNumber});
}

class VerifyOtpEvent extends AuthEvent {
  final String phoneNumber;
  final String otp;
  VerifyOtpEvent({required this.phoneNumber, required this.otp});
}

// class RegisterEvent extends AuthEvent {
//   final String fullName;
//   final String phoneNumber;
//   final String countryCode;
//   final String? referalCode;
//   RegisterEvent({
//     required this.fullName,
//     required this.phoneNumber,
//     required this.countryCode,
//     this.referalCode,
//   });
// }

// class RegisterRequestOtpEvent extends AuthEvent {
//   final String phoneNumber;
//   RegisterRequestOtpEvent({required this.phoneNumber});
// }

// class RegisterVerifyOtpEvent extends AuthEvent {
//   final String phoneNumber;
//   final String otp;
//   RegisterVerifyOtpEvent({required this.phoneNumber, required this.otp});
// }

// class RegisterResendOtpEvent extends AuthEvent {
//   final String phoneNumber;
//   RegisterResendOtpEvent({required this.phoneNumber});
// }

class Reset extends AuthEvent {}
