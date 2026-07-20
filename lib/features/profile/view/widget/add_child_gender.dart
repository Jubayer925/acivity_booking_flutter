import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/app_images/app_images.dart';
import 'gender_item.dart';
class AddChildGender extends StatelessWidget {
  const AddChildGender({
    super.key,
    required this.genderController,
  });

  final TextEditingController genderController;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      read: true,
      controller: genderController,
      onTap: () {
        FocusScope.of(context).unfocus(); // hide keyboard

        showModalBottomSheet(
          context: context,
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (context) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GenderItem(
                    label: "Male",
                    onTap: () {
                      genderController.text = "Male";
                      Navigator.pop(context);
                    },
                  ),
                  SizedBox(height: 10),
                  GenderItem(
                    label: "Female",
                    onTap: () {
                      genderController.text = "Female";
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            );
          },
        );
      },

      hintText: "Male",
      rightIcon: SvgPicture.asset(AppImages.dropDownGender, height: 16.h, width: 16.w,),
      height: 48.h,
    );
  }
}