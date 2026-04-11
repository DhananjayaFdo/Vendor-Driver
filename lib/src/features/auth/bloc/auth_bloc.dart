import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:laundry_driver/src/core/constants/constants.dart';
import 'package:laundry_driver/src/core/services/services.dart';
import 'package:laundry_driver/src/features/auth/domain/entity/login.dart';
import 'package:laundry_driver/src/features/auth/domain/entity/user.dart';
import 'package:laundry_driver/src/features/auth/domain/usecase/auth_usecase.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthUsecase usecase;
  final SecureStorageService storage;
  final ConnectivityCubit connectivity;
  AuthBloc({
    required this.usecase,
    required this.storage,
    required this.connectivity,
  }) : super(AuthState()) {
    on<LoginEvent>(_onLogin);
    on<VerifyOtpEvent>(_onVerifyOtp);
    // on<RegisterEvent>(_onRegister);
    // on<RegisterRequestOtpEvent>(_onRegisterRequestOtp);
    // on<RegisterVerifyOtpEvent>(_onRegisterVerifyOtp);
    // on<RegisterResendOtpEvent>(_onRegisterResendOtp);
    on<Reset>(_onReset);
  }

  FutureOr<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    final isConnected = await connectivity.checkConnectivity();
    if (!isConnected) {
      emit(state.copyWithh(loginStatus: ApiResponseStatus.connectionFailure));
      return;
    }

    emit(state.copyWithh(loginStatus: ApiResponseStatus.loading));

    final result = await usecase.login(
      phoneNumber: event.phoneNumber,
    );

    if (result.success) {
      emit(
        state.copyWithh(
          loginStatus: ApiResponseStatus.success,
          otp: result.data,
          success: result.message,
          requestOtpSuccess: true,
        ),
      );
    } else {
      emit(
        state.copyWithh(
          loginStatus: ApiResponseStatus.failure,
          error: result.message ?? result.error?.message ?? "",
        ),
      );
    }

    _setLoginInitials(emit);
  }

  FutureOr<void> _onVerifyOtp(VerifyOtpEvent event, Emitter<AuthState> emit) async {
    final isConnected = await connectivity.checkConnectivity();
    if (!isConnected) {
      emit(state.copyWithh(verifyOtpStatus: ApiResponseStatus.connectionFailure));
      return;
    }

    emit(state.copyWithh(verifyOtpStatus: ApiResponseStatus.loading));

    final result = await usecase.verifyOtp(
      phoneNumber: event.phoneNumber,
      otp: event.otp,
    );

    final accessToken = result.data!.accessToken ?? "";
    final refreshToken = result.data?.refreshToken ?? "";
    final userId = result.data?.user?.id ?? "";

    if (result.success && result.data != null && accessToken.isNotEmpty && refreshToken.isNotEmpty && userId.isNotEmpty) {
      await storage.writeData(Queries.accessToken, accessToken);
      await storage.writeData(Queries.refreshToken, refreshToken);
      await storage.writeData(Queries.userID, userId);

      emit(
        state.copyWithh(
          verifyOtpStatus: ApiResponseStatus.success,
          loginEntity: result.data,
          success: result.message,
        ),
      );
    } else {
      emit(
        state.copyWithh(
          verifyOtpStatus: ApiResponseStatus.failure,
          error: result.message ?? result.error?.message ?? "Login failed",
        ),
      );
    }

    _setVerifyOtpInitials(emit);
  }

  // FutureOr<void> _onRegister(RegisterEvent event, Emitter<AuthState> emit) async {
  //   final isConnected = await connectivity.checkConnectivity();
  //   if (!isConnected) {
  //     emit(state.copyWithh(registerStatus: ApiResponseStatus.connectionFailure));
  //     return;
  //   }

  //   emit(state.copyWithh(registerStatus: ApiResponseStatus.loading));

  //   final result = await usecase.register(
  //     fullName: event.fullName,
  //     phoneNumber: event.phoneNumber,
  //     countryCode: event.countryCode,
  //     referralCode: event.referalCode,
  //   );

  //   if (result.success && result.data != null) {
  //     emit(
  //       state.copyWithh(
  //         registerStatus: ApiResponseStatus.success,
  //         registerEntity: result.data,
  //         success: result.message,
  //       ),
  //     );
  //   } else {
  //     emit(
  //       state.copyWithh(
  //         registerStatus: ApiResponseStatus.failure,
  //         error: result.message ?? result.error?.message ?? "",
  //       ),
  //     );
  //   }
  //   _setRegisterInitials(emit);
  // }

  // FutureOr<void> _onRegisterRequestOtp(RegisterRequestOtpEvent event, Emitter<AuthState> emit) async {
  //   final isConnected = await connectivity.checkConnectivity();
  //   if (!isConnected) {
  //     emit(state.copyWithh(registerRequestOtpStatus: ApiResponseStatus.connectionFailure));
  //     return;
  //   }

  //   emit(state.copyWithh(registerRequestOtpStatus: ApiResponseStatus.loading));

  //   final result = await usecase.registerRequestOtp(
  //     phoneNumber: event.phoneNumber,
  //   );

  //   if (result.success) {
  //     emit(
  //       state.copyWithh(
  //         requestOtpSuccess: true,
  //         registerRequestOtpStatus: ApiResponseStatus.success,
  //         success: result.message,
  //       ),
  //     );
  //   } else {
  //     emit(
  //       state.copyWithh(
  //         registerRequestOtpStatus: ApiResponseStatus.failure,
  //         error: result.message ?? result.error?.message ?? "",
  //       ),
  //     );
  //   }
  //   _setRegisterRequestOtpInitials(emit);
  // }

  // FutureOr<void> _onRegisterVerifyOtp(RegisterVerifyOtpEvent event, Emitter<AuthState> emit) async {
  //   final isConnected = await connectivity.checkConnectivity();
  //   if (!isConnected) {
  //     emit(state.copyWithh(registerVerifyOtpStatus: ApiResponseStatus.connectionFailure));
  //     return;
  //   }

  //   emit(state.copyWithh(registerVerifyOtpStatus: ApiResponseStatus.loading));

  //   final result = await usecase.registerVerifyOtp(
  //     phoneNumber: event.phoneNumber,
  //     otp: event.otp,
  //   );

  //   if (result.success) {
  //     emit(
  //       state.copyWithh(
  //         verifyOtpSuccess: true,
  //         registerVerifyOtpStatus: ApiResponseStatus.success,
  //         success: result.message,
  //       ),
  //     );
  //   } else {
  //     emit(
  //       state.copyWithh(
  //         registerVerifyOtpStatus: ApiResponseStatus.failure,
  //         error: result.message ?? result.error?.message ?? "",
  //       ),
  //     );
  //   }

  //   _setRegisterVerifyOtpInitials(emit);
  // }

  // FutureOr<void> _onRegisterResendOtp(RegisterResendOtpEvent event, Emitter<AuthState> emit) async {
  //   final isConnected = await connectivity.checkConnectivity();
  //   if (!isConnected) {
  //     emit(state.copyWithh(registerResendOtpStatus: ApiResponseStatus.connectionFailure));
  //     return;
  //   }

  //   emit(state.copyWithh(registerResendOtpStatus: ApiResponseStatus.loading));

  //   final result = await usecase.registerResendOtp(
  //     phoneNumber: event.phoneNumber,
  //   );

  //   if (result.success) {
  //     emit(
  //       state.copyWithh(
  //         resendOtpSuccess: true,
  //         registerResendOtpStatus: ApiResponseStatus.success,
  //         success: result.message,
  //       ),
  //     );
  //   } else {
  //     emit(
  //       state.copyWithh(
  //         registerResendOtpStatus: ApiResponseStatus.failure,
  //         error: result.message ?? result.error?.message ?? "",
  //       ),
  //     );
  //   }

  //   _setRegisterResendOtpInitials(emit);
  // }

  FutureOr<void> _onReset(Reset event, Emitter<AuthState> emit) async {
    emit(AuthState());
  }

  void _setLoginInitials(Emitter<AuthState> emit) => emit(
    state.copyWithh(
      loginStatus: ApiResponseStatus.initial,
      error: "",
      success: "",
    ),
  );

  void _setVerifyOtpInitials(Emitter<AuthState> emit) => emit(
    state.copyWithh(
      verifyOtpStatus: ApiResponseStatus.initial,
      error: "",
      success: "",
    ),
  );

  // void _setRegisterInitials(Emitter<AuthState> emit) => emit(
  //   state.copyWithh(
  //     registerStatus: ApiResponseStatus.initial,
  //     error: "",
  //     success: "",
  //   ),
  // );

  // void _setRegisterRequestOtpInitials(Emitter<AuthState> emit) => emit(
  //   state.copyWithh(
  //     registerRequestOtpStatus: ApiResponseStatus.initial,
  //     error: "",
  //     success: "",
  //   ),
  // );

  // void _setRegisterVerifyOtpInitials(Emitter<AuthState> emit) => emit(
  //   state.copyWithh(
  //     registerVerifyOtpStatus: ApiResponseStatus.initial,
  //     error: "",
  //     success: "",
  //   ),
  // );

  // void _setRegisterResendOtpInitials(Emitter<AuthState> emit) => emit(
  //   state.copyWithh(
  //     registerResendOtpStatus: ApiResponseStatus.initial,
  //     error: "",
  //     success: "",
  //   ),
  // );
}
