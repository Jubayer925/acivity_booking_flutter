import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/app_images/app_images.dart';


class AddChildDate extends StatelessWidget {
  const AddChildDate({
    super.key,
    required this.dateController,
  });

  final TextEditingController dateController;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      onTap: () async {
        FocusScope.of(context).unfocus();

        DateTime? pickedDate = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(1990),
            lastDate: DateTime(2035),
            builder: (context, child) {
              return Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: ColorScheme.light(
                      primary: Colors.blue,
                      onPrimary: Colors.white,
                      onSurface: Colors.black,
                    ),
                  ),
                  child: child!
              );
            }
        );

        if (pickedDate != null) {
          dateController.text =
          "${pickedDate.day.toString().padLeft(2, '0')}/"
              "${pickedDate.month.toString().padLeft(2, '0')}/"
              "${pickedDate.year}";
        }
      },
      read: true,
      controller: dateController,
      rightIcon: SvgPicture.asset(AppImages.dateIcon, height: 24.h, width: 24.w),
      hintText: "01/02/2002",
      height: 48.h,
    );
  }
}


