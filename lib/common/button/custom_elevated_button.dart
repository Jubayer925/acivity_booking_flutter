import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../util/app_colors/app_colors.dart';
import '../../util/text_style/app_text_style.dart';

class CustomElevatedButton extends StatelessWidget {
  final BuildContext? context;
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor; // Ignored when gradient is applied
  final TextStyle? textStyle;
  final EdgeInsets? padding;
  final BorderSide? borderSide;
  final dynamic height;
  final dynamic width;
  final dynamic radius;
  final Gradient? gradient;
  final Widget? child;

  const CustomElevatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.borderSide,
    this.textStyle,
    this.padding,
    this.height,
    this.width,
    this.radius = 58.0,
    this.gradient, this.context, this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 58.h,
      width: width ?? double.infinity,
      child: InkWell(
        borderRadius: BorderRadius.circular(radius),
        onTap: onPressed,
        child: Ink(
          decoration: BoxDecoration(
            gradient: gradient ??
                const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFF4912E), // top
                    Color(0xFFEC387D), // bottom
                  ],
                ),
            borderRadius: BorderRadius.circular(radius),
            border: borderSide != null
                ? Border.fromBorderSide(borderSide!)
                : null,
          ),
          child: Container(
            alignment: Alignment.center,
            padding: padding ?? EdgeInsets.symmetric(vertical: 13.h, horizontal: 55.w),
            child: child?? Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textStyle ??
                  AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.whiteColor,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
