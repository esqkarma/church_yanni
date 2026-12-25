import 'package:church_user/shared/widgets/app_snackbar/app_snack_bar.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';

import 'dart:async';

import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:material_ui/material_ui.dart';

class VerifyNumberPage extends StatefulWidget {
  final ValueChanged<String>? onVerify;
  final VoidCallback? onResendOtp;

  const VerifyNumberPage({super.key, this.onVerify, this.onResendOtp});

  @override
  State<VerifyNumberPage> createState() => _VerifyNumberPageState();
}

class _VerifyNumberPageState extends State<VerifyNumberPage> {
  static const int _initialSeconds = 28;

  final List<TextEditingController> _controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );

  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  final ValueNotifier<int> _remainingSeconds = ValueNotifier(_initialSeconds);

  final ValueNotifier<bool> _isOtpComplete = ValueNotifier(false);

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  @override
  void dispose() {
    _timer?.cancel();

    for (final controller in _controllers) {
      controller.dispose();
    }

    for (final focusNode in _focusNodes) {
      focusNode.dispose();
    }

    _remainingSeconds.dispose();
    _isOtpComplete.dispose();

    super.dispose();
  }

  void _startCountdown() {
    _timer?.cancel();
    _remainingSeconds.value = _initialSeconds;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds.value > 0) {
        _remainingSeconds.value--;
      } else {
        timer.cancel();
      }
    });
  }

  void _onOtpChanged(String value, int index) {
    if (value.isNotEmpty && index < 5) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }

    _updateOtpStatus();
  }

  void _updateOtpStatus() {
    final isComplete = _controllers.every(
      (controller) => controller.text.length == 1,
    );

    _isOtpComplete.value = isComplete;
  }

  String get _otpCode =>
      _controllers.map((controller) => controller.text).join();

  void _verifyOtp() {
    if (!_isOtpComplete.value) {
      AppSnackBar.error(
        context,
        AppLocalizations.of(context)!.pleaseEnterThe6DigitVerificationCode,
      );
      return;
    }

    widget.onVerify?.call(_otpCode);
  }

  void _resendOtp() {
    if (_remainingSeconds.value > 0) return;

    for (final controller in _controllers) {
      controller.clear();
    }

    _updateOtpStatus();
    _focusNodes.first.requestFocus();

    _startCountdown();
    widget.onResendOtp?.call();
  }

  String _formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final remaining = (seconds % 60).toString().padLeft(2, '0');

    return '$minutes:$remaining';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBar(
        title: AppLocalizations.of(context)!.otpVerification,
        showBackButton: true,
      ),
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.paddingLG,
            vertical: AppSizes.paddingLG,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Heading
              Text(
                AppLocalizations.of(context)!.verifyNumber,
                style: AppFonts.title.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),

              SizedBox(height: AppSizes.paddingMD),

              // Description
              Text(
                AppLocalizations.of(context)!.enterOtpDescription,
                style: AppFonts.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),

              SizedBox(height: AppSizes.paddingXL),

              // OTP input fields
              Row(
                children: List.generate(
                  6,
                  (index) => Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: index == 5 ? 0 : AppSizes.paddingSM,
                      ),
                      child: _buildOtpField(index),
                    ),
                  ),
                ),
              ),

              SizedBox(height: AppSizes.paddingXL),

              // Verify button
              ValueListenableBuilder<bool>(
                valueListenable: _isOtpComplete,
                builder: (context, isComplete, child) {
                  return ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: AppSizes.buttonHeight * 0.9,
                    ),
                    child: ElevatedButton(
                      onPressed: _verifyOtp,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppSizes.radiusMD,
                          ),
                        ),
                      ),
                      child: Text(
                        AppLocalizations.of(context)!.verifyContinue,
                        style: AppFonts.button.copyWith(
                          fontSize: AppSizes.fontSM,
                        ),
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: AppSizes.paddingMD),

              // Resend countdown
              Center(
                child: ValueListenableBuilder<int>(
                  valueListenable: _remainingSeconds,
                  builder: (context, seconds, child) {
                    if (seconds > 0) {
                      return Text(
                        AppLocalizations.of(context)!
                            .resendCodeIn(_formatTime(seconds)),
                        style: AppFonts.caption.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      );
                    }

                    return TextButton(
                      onPressed: _resendOtp,
                      child: Text(
                        AppLocalizations.of(context)!.resendCode,
                        style: AppFonts.caption.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOtpField(int index) {
    return SizedBox(
      height: AppSizes.textFieldHeight,
      child: TextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        style: AppFonts.title.copyWith(color: AppColors.textPrimary),
        inputFormatters: const [],
        decoration: InputDecoration(
          counterText: '',
          contentPadding: EdgeInsets.zero,
          filled: true,
          fillColor: AppColors.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusMD),
            borderSide: const BorderSide(color: AppColors.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusMD),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
        ),
        onChanged: (value) => _onOtpChanged(value, index),
      ),
    );
  }
}
