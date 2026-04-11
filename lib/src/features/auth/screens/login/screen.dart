import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_main_button/flutter_main_button.dart';
import 'package:go_router/go_router.dart';
import 'package:intl_phone_pick/international_phone_input.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/constants/constants.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';
import 'package:laundry_driver/src/core/services/services.dart';
import 'package:laundry_driver/src/core/widgets/widgets.dart';
import 'package:laundry_driver/src/features/auth/bloc/auth_bloc.dart';

import 'package:laundry_driver/src/features/driver/home/screen.dart';
import 'package:laundry_driver/src/features/screens.dart';

class LoginScreen extends StatefulWidget {
  static const String route = 'login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with TickerProviderStateMixin {
  final _authBloc = getIt<AuthBloc>();

  final _formKey = GlobalKey<FormState>();
  final _phoneCtrl = TextEditingController();

  Country selectedCountry = countries.first;

  final otpControllers = List.generate(6, (_) => TextEditingController());
  final otpFocusNodes = List.generate(6, (_) => FocusNode());

  late final AnimationController _fadeCtrl;
  late final Animation<double> _fadeAnim;
  late final Animation<Offset> _slideAnim;

  late final AnimationController _driftCtrl;

  @override
  void initState() {
    super.initState();
    _authBloc.add(Reset());

    _fadeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    )..forward();
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, .06),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut));

    _driftCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    _driftCtrl.dispose();
    _phoneCtrl.dispose();
    for (final c in otpControllers) {
      c.dispose();
    }
    for (final f in otpFocusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String get _fullPhone => '${selectedCountry.fullDialCode}${_phoneCtrl.text.trim()}';

  void _submit(AuthState state) {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (state.requestOtpSuccess) {
      // Step 2 — verify OTP
      _authBloc.add(
        VerifyOtpEvent(
          phoneNumber: _fullPhone,
          otp: otpControllers.map((e) => e.text).join(),
        ),
      );
    } else {
      // Step 1 — request OTP
      _authBloc.add(LoginEvent(phoneNumber: _fullPhone));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      bloc: _authBloc,
      listener: (context, state) {
        if (state.isConFailure) {
          SnackBarAlerts.showNoConnection(context);
        } else if (state.isLoginStatusSuccess) {
          SnackBarAlerts.showSuccess(context, 'OTP sent successfully 📱');
        } else if (state.isVerifyOtpStatusSuccess) {
          SnackBarAlerts.showSuccess(context, 'Welcome back! 🧺');
          context.goNamed(DriverHomeScreen.route);
        } else if (state.stateFilure && state.error.isNotEmpty) {
          SnackBarAlerts.showError(context, state.error);
        }
      },
      builder: (context, state) {
        final isOtpStep = state.requestOtpSuccess;

        return Scaffold(
          backgroundColor: AppColors.surface,
          body: AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle.light,
            child: FadeTransition(
              opacity: _fadeAnim,
              child: SlideTransition(
                position: _slideAnim,
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── Hero ────────────────────────────────────────
                        LoginHero(driftCtrl: _driftCtrl),

                        // ── Form ─────────────────────────────────────────
                        Padding(
                          padding: const EdgeInsets.fromLTRB(24, 30, 24, 32),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Title
                              Text(
                                isOtpStep ? 'Enter OTP 🔐' : 'Welcome back 👋',
                                style: context.textStyleH5?.copyWith(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.text,
                                  letterSpacing: -.4,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                isOtpStep ? 'Enter the 6-digit code sent to your number' : 'Sign in to your vendor account',
                                style: context.textStyleMedium?.copyWith(color: AppColors.muted, height: 1.57),
                              ),
                              const SizedBox(height: 28),

                              // ── Phone field ────────────────────────────
                              Text('📱  Phone Number', style: context.textStyleLarge),
                              const SizedBox(height: 7),
                              IgnorePointer(
                                ignoring: isOtpStep,
                                child: Opacity(
                                  opacity: isOtpStep ? 0.7 : 1.0,
                                  child: InternationalPhoneInput(
                                    padding: .zero,
                                    controller: _phoneCtrl,
                                    borderRadius: BorderRadius.circular(18),
                                    borderColor: AppColors.primaryLight,
                                    backgroundColor: AppColors.primary.withValues(alpha: .05),
                                    onChanged: (country, _) => setState(() => selectedCountry = country),
                                    autovalidateMode: AutovalidateMode.disabled,
                                    initialCountry: countries.firstWhereOrNull((e) => e.fullDialCode == '+94'),
                                    countrySelectorBackgroundColor: Colors.transparent,
                                    hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: AppColors.grey60,
                                    ),
                                    labelStyle: context.textStyleMedium,
                                    isRequired: true,
                                  ),
                                ),
                              ),

                              // ── OTP fields (step 2) ────────────────────
                              if (isOtpStep) ...[
                                const SizedBox(height: 24),
                                Text('🔒  One-Time Password', style: context.textStyleLarge),
                                const SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: List.generate(6, (i) {
                                    return OtpCell(
                                      controller: otpControllers[i],
                                      focusNode: otpFocusNodes[i],
                                      onChanged: (v) {
                                        if (v.length == 1 && i < 5) {
                                          otpFocusNodes[i + 1].requestFocus();
                                        } else if (v.isEmpty && i > 0) {
                                          otpFocusNodes[i - 1].requestFocus();
                                        }
                                      },
                                    );
                                  }),
                                ),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton(
                                    onPressed: () => _authBloc.add(LoginEvent(phoneNumber: _fullPhone)),
                                    child: Text(
                                      'Resend OTP →',
                                      style: context.textStyleMedium?.copyWith(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ),
                              ],

                              const SizedBox(height: 20),

                              // ── CTA button ─────────────────────────────
                              MainButton(
                                text: isOtpStep ? 'Verify & Sign In' : 'Send OTP',
                                isLoading: state.loginStatus == ApiResponseStatus.loading || state.verifyOtpStatus == ApiResponseStatus.loading,
                                gradient: AppColors.primaryGradient,
                                onPressed: () => _submit(state),
                              ),

                              const SizedBox(height: 30),

                              // Terms
                              Center(
                                child: Text(
                                  'By signing in you agree to our Terms of Service\nand Privacy Policy.',
                                  textAlign: TextAlign.center,
                                  style: context.textStyleXtraSmall?.copyWith(
                                    color: AppColors.muted.withValues(alpha: .65),
                                    height: 1.7,
                                    letterSpacing: .3,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
