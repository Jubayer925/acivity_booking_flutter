import 'package:fahader1/common/button/custom_elevated_button.dart';
import 'package:fahader1/features/profile/controller/profile_controller.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../common/widgets/auth_app_bar.dart';
import '../../../../util/text_style/app_text_style.dart';

class EditVerificationScreen extends StatefulWidget {
  static const String routeName = '/edit_varify_screen';

  final String name;
  final String phone;
  final String email;
  final String cityId;
  final XFile? image;

  const EditVerificationScreen({
    Key? key,
    required this.phone,
    required this.name,
    required this.email,
    required this.cityId,
    this.image,
  }) : super(key: key);

  @override
  State<EditVerificationScreen> createState() => _EditVerificationScreenState();
}

class _EditVerificationScreenState extends State<EditVerificationScreen> {
  String _otpCode = "";
  bool _canResend = false;
  int _resendTimer = 60;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _updateOtp(String code) {
    setState(() {
      _otpCode = code;
    });
  }

  void _startResendTimer() {
    setState(() {
      _canResend = false;
      _resendTimer = 60;
    });

    // Timer logic
    Future.delayed(Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _resendTimer--;
        });
        if (_resendTimer > 0) {
          _startResendTimer();
        } else {
          setState(() {
            _canResend = true;
          });
        }
      }
    });
  }

  void _resendCode() {
    if (_canResend) {
      print("📤 Resend OTP requested for: ${widget.phone}");

      // TODO: Call your resend OTP API here
      // Example:
      // await api.resendOtp(phone: widget.phone);

      Get.snackbar(
        "OTP Resent",
        "New code sent to ${widget.phone}",
        duration: Duration(seconds: 2),
      );

      _startResendTimer();
    }
  }

  void _verifyOtp() {
    if (_otpCode.isNotEmpty && _otpCode.length == 4) {
      print("✅ Verify OTP pressed");
      print("📱 Phone: ${widget.phone}");
      print("🔢 OTP: $_otpCode");
      print("👤 Name: ${widget.name}");
      print("📧 Email: ${widget.email}");
      print("🏙️ City ID: ${widget.cityId}");
      print("🖼️ Image: ${widget.image?.path ?? 'No image'}");

      // TODO: Call your OTP verification API here
      final ProfileController profileController = Get.find<ProfileController>();
      profileController.editVerifyOtpInfo(
          name: widget.name.toString(),
          otp: _otpCode.toString(),
          phone: widget.phone.toString(),
          email: widget.email.toString(),
          cityId: widget.cityId.toString(),
          image: widget.image,
          context: context);

    } else {
      Get.snackbar(
        "Error",
        "Please enter a 4-digit OTP code",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AuthAppBar(title: "Verify phone number".tr),
                SizedBox(height: 97.h),
                Text(
                  "${"We have sent the code verification to your phone number".tr}\n${widget.phone}",
                  style: AppTextStyle.regularBlack12().copyWith(
                    color: Color(0xff636F85),
                    fontSize: 18.sp,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 60.h),
                OtpTextField(
                  contentPadding: const EdgeInsets.all(25),
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  enabled: true,
                  numberOfFields: 4,
                  fieldWidth: 71.92.w,
                  fieldHeight: 71.92.h,
                  borderRadius: BorderRadius.circular(7.38.r),
                  showFieldAsBox: true,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  filled: true,
                  fillColor: Color(0xffEC3A7C).withValues(alpha: 0.1),
                  borderWidth: 1.0.w,
                  enabledBorderColor: const Color(0xffDFDFDF),
                  borderColor: Colors.black,
                  focusedBorderColor: Color(0xffEC397C),
                  textStyle: AppTextStyle.style(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textColor,
                  ),
                  onCodeChanged: _updateOtp,
                  onSubmit: _updateOtp,
                ),
                SizedBox(height: 60.h),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     Row(
                //       children: [
                //         InkWell(
                //           onTap: _canResend ? _resendCode : null,
                //           child: Text(
                //             "Resend Code".tr,
                //             style: AppTextStyle.style(
                //               color: _canResend
                //                   ? AppColors.c25221F
                //                   : Colors.grey,
                //               fontSize: 14,
                //             ),
                //           ),
                //         ),
                //         const SizedBox(width: 5),
                //         if (!_canResend)
                //           Text(
                //             'In $_resendTimer second${_resendTimer != 1 ? 's' : ''}',
                //             style: AppTextStyle.style(
                //               color: AppColors.c25221F,
                //               fontSize: 14,
                //             ),
                //           ),
                //       ],
                //     ),
                //   ],
                // ),
                SizedBox(height: 91.h),
                CustomElevatedButton(
                  text: "Verify".tr,
                  onPressed: _verifyOtp,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}