import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../util/text_style/app_text_style.dart';


class CategoryItem extends StatelessWidget {
  final bool isSelected;
  final String title;
  final String iconPath;

  const CategoryItem({
    super.key,
    required this.isSelected,
    required this.title,
    required this.iconPath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: isSelected ? 50.h : 44.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isSelected
              ? const [
            Color(0xFFF4912E),
            Color(0xFFEC387D),
          ]
              : const [
            Color(0xFFEFEFEF),
            Color(0xFFEFEFEF),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      padding: const EdgeInsets.all(1),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipOval(
                child: CustomNetworkImage(
                  imageUrl:  iconPath,
                  height: 24.h,
                  width: 24.w,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                title,
                style: AppTextStyle.mediumBlack12().copyWith(
                  fontSize: isSelected ? 16.sp : 14.sp,
                  color: const Color(0xff000080),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
