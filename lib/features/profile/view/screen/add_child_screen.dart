import 'dart:io';
import 'package:fahader1/features/profile/controller/profile_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:fahader1/common/button/custom_elevated_button.dart';
import 'package:fahader1/common/widgets/custom_app_bar.dart';
import 'package:fahader1/features/profile/controller/add_child_controller.dart';
import 'package:fahader1/features/profile/view/screen/change_password_screen.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:dotted_border/dotted_border.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../widget/add_child_date.dart';
import '../widget/add_child_gender.dart';


class AddChildScreen extends StatelessWidget {
  static const String routeName = '/AddChildScreen';

   AddChildScreen({super.key});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController genderController = TextEditingController();


  final AddChildController controller = Get.find<AddChildController>();
  final ProfileController profileController = Get.find<ProfileController>();




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          CustomAppBar(title: "Add Child"),
          SizedBox(height: 40.h,),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Child Name".tr,
                    style: AppTextStyle.regularBlack12().copyWith(
                        color: Color(0xff4F586D),
                        fontSize: 16.sp
                    ),
                  ),
                  SizedBox(height: 8.h,),
                  CustomTextField(
                    controller: nameController,
                    hintText: "Child Name",
                    height: 48.h,
                  ),
                  SizedBox(height: 16.h,),

                  Row(
                    children: [
                      Expanded(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Date of Birth".tr,
                            style: AppTextStyle.regularBlack12().copyWith(
                                color: Color(0xff4F586D),
                                fontSize: 16.sp
                            ),
                          ),
                          SizedBox(height: 8.h,),
                          AddChildDate(dateController: dateController)
                          ,
                        ],
                      )),
                      SizedBox(width: 16.w,),
                      Expanded(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Gender".tr,
                            style: AppTextStyle.regularBlack12().copyWith(
                                color: Color(0xff4F586D),
                                fontSize: 16.sp
                            ),
                          ),
                          SizedBox(height: 8.h,),
                          AddChildGender(genderController: genderController),
                        ],
                      )),
                    ],
                  ),
                  SizedBox(height: 16.h,),
                  // Text(
                  //   "Child Age".tr,
                  //   style: AppTextStyle.regularBlack12().copyWith(
                  //       color: Color(0xff4F586D),
                  //       fontSize: 16.sp
                  //   ),
                  // ),
                  // SizedBox(height: 8.h,),
                  // CustomTextField(
                  //   controller: ageController,
                  //   hintText: "Child Age",
                  //   height: 48.h,
                  // ),
                  SizedBox(height: 16.h,),
                  Text(
                    "Upload Child Image".tr,
                    style: AppTextStyle.regularBlack12().copyWith(
                        color: Color(0xff4F586D),
                        fontSize: 16.sp
                    ),
                  ),
                  SizedBox(height: 20.h,),

                  Obx(() => SizedBox(
                    child: controller.selectedChildImage.value == null? DottedBorder(
                      options: RoundedRectDottedBorderOptions(
                        color: Color(0xffF4912E),
                        dashPattern: const [6, 6],
                        strokeWidth: 1.0, radius: Radius.circular(12),
                      ),

                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12.r),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: Colors.transparent,
                          ),
                          child: Padding(padding: EdgeInsets.all(24), child:
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset(AppImages.upPhotoLogo, height: 48.h, width: 48.w,),
                              SizedBox(height: 20.h,),
                              Text(
                                "Upload Child Photo".tr,
                                style: AppTextStyle.regularBlack12().copyWith(
                                    color: Color(0xff11181C),
                                    fontSize: 14.sp
                                ),
                              ),
                              SizedBox(height: 6.h,),
                              Text(
                                "PNG or JPG".tr,
                                style: AppTextStyle.regularBlack12().copyWith(
                                    color: Color(0xff64696B),
                                    fontSize: 12.sp
                                ),
                              ),
                              SizedBox(height: 20.h,),
                              CustomElevatedButton( padding: EdgeInsets.zero,text: "Upload", textStyle: AppTextStyle.mediumBlack12().copyWith(fontSize: 12.sp, color: Colors.white), onPressed: () {_showPicker(context, isFront: true);}, height: 30.h, width: 90.w,)
                            ],
                          ),),
                        ),
                      ),
                    ) : ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: GestureDetector(
                        onTap: () {
                          _showPicker(context, isFront: true);
                        },
                        child: Image.file(
                          File(controller.selectedChildImage.value!.path),
                          width: double.infinity,
                          height: 200.h,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ) ,
                  )),
                ],
              ),),
            ),
          ),
         SizedBox(height: 60.h,),

          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 20),
            child: DuoButtonRow(onCancel: () {
              Get.back();
            }, onOk: () async {
              final currentContext = context;
              if(nameController.text.isNotEmpty && dateController.text.isNotEmpty && genderController.text.isNotEmpty && controller.selectedChildImage.value != null) {
                if(kDebugMode) {
                  print("name: ${nameController.text}");
                  print("date: ${dateController.text}");
                  print("gender: ${genderController.text.toLowerCase()}");
                  print("image: ${controller.selectedChildImage.value?.path}");
                }

                final success = await controller.addChildInfo(
                    name: nameController.text.toString(),
                    gender: genderController.text.toLowerCase().toString(),
                    dateOfBirth: dateController.text.toString(),
                    image: controller.selectedChildImage.value
                );

                if(success) {
                  // Show snackbar
                  Get.snackbar(
                    'Success',
                    'Child added successfully',
                    snackPosition: SnackPosition.BOTTOM,
                    duration: Duration(seconds: 2),
                  );

                  profileController.getProfile();
                  await Future.delayed(Duration(seconds: 3));

                  if (currentContext.mounted) {
                    Navigator.pop(currentContext);
                  } else {
                    Get.back();
                  }
                }
              } else {
                Get.snackbar("Error", "Please fill all fields");
              }
            }, okText: "Submit"),
          ),
          SizedBox(height: 20,)
        ],
      )),
    );
  }

  void _showPicker(BuildContext context, {required bool isFront}) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  controller.pickImage(ImageSource.gallery, isFront: isFront);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera),
                title: const Text('Camera'),
                onTap: () {
                  controller.pickImage(ImageSource.camera, isFront: isFront);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

}

