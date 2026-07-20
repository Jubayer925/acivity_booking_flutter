import 'package:fahader1/features/auth/view/screen/login_screen.dart';
import 'package:fahader1/features/profile/controller/profile_controller.dart';
import 'package:fahader1/features/profile/view/screen/change_password_screen.dart';
import 'package:fahader1/features/profile/view/screen/edit_information_screen.dart';
import 'package:fahader1/features/profile/view/widget/logout_dialogue.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/custom_container.dart';
import '../../../../util/app_constants/app_constants.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/helper/sharepreference_class.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../screen/language_screen.dart';
import 'delete_account.dart';


class ProfileBottomCard extends StatelessWidget {
   ProfileBottomCard({super.key});

  final ProfileController profileController  = Get.find<ProfileController>();


  @override
  Widget build(BuildContext context) {
    return Custom20BlurContainer(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          ProfileSameRow(
            title: "Edit Information",
            onTap: (){
              Get.toNamed(EditInformationScreen.routeName);
            },
            icon: AppImages.editInfo,
          ),
          ProfileSameRow(
            title: "Language",
            onTap: (){
              Get.toNamed(LanguageScreen.routeName);
            },
            icon: AppImages.lang,
          ),
          ProfileSameRow(
            title: "Change Password",
            onTap: (){
              Get.toNamed(ChangePasswordScreen.routeName);
            },
            icon: AppImages.lock,
          ),
          ProfileSameRow(
            title: "Delete Account",
            onTap: (){
              showDialog(
                context: context,
                builder: (context) {
                  return DeleteDialog(
                    onCancel: () => Navigator.pop(context),
                    onConfirm: () {
                      profileController.deleteAccountInfo();
                    },
                  );
                },
              );
            },
            icon: AppImages.trash,
          ),
          GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) {
                  return LogoutDialog(
                    onCancel: () => Navigator.pop(context),
                    onConfirm: () async {
                      await SharedPreferencesClass.setValue('user_type', 'guest');
                      await SharedPreferencesClass.setValue(AppConstants.token, "");
                      await SharedPreferencesClass.setValue(AppConstants.isLogIn, "false");
                      Get.offAllNamed(LoginScreen.routeName);
                    },
                  );
                },
              );
            },
            child: Row(
              children: [
                SvgPicture.asset(AppImages.logout, height: 24.h, width: 24.w,),
                SizedBox(width: 12.w,),
                Text(
                  "Log Out".tr,
                  style: AppTextStyle.regularBlack12().copyWith(
                    color: Color(0xffFF4842),
                    fontSize: 14.sp,
                  ),
                ),
                Spacer(),
                SvgPicture.asset(AppImages.rightArrow, height: 16.h, width: 16.w,)
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileSameRow extends StatelessWidget {
  final dynamic icon;
  final String title;
  final VoidCallback onTap;
  const ProfileSameRow({
    super.key,required this.title, required this.onTap,required this.icon
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Row(
            children: [
              SvgPicture.asset(icon, height: 20.h, width: 20.w,),
              SizedBox(width: 12.w,),
              Text(
                title.tr,
                style: AppTextStyle.regularBlack12().copyWith(
                  color: Color(0xff071431),
                  fontSize: 14.sp,
                ),
              ),
              Spacer(),
              SvgPicture.asset(AppImages.rightArrow, height: 16.h, width: 16.w,)
            ],
          ),
        ),
        SizedBox(height: 16.h,),
        Container(width: double.infinity, height: 0.5.h,color: Color(0xffDFE0E4),),
        SizedBox(height: 16.h,),
      ],
    );
  }
}
