import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Custom20BlurContainer extends StatelessWidget {
  final Widget? child;
  final double? width;
  final double? height;
  final double? borderWidth;
  final Color? borderColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final Color? backgroundColor;
  final BoxShadow? boxShadow;
  final EdgeInsetsGeometry? margin;
  final AlignmentGeometry? alignment;

  const Custom20BlurContainer({
    super.key,
    this.child,
    this.width,
    this.height,
    this.borderWidth,
    this.borderColor,
    this.borderRadius,
    this.padding,
    this.color,
    this.backgroundColor,
    this.boxShadow,
    this.margin,
    this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height,
      margin: margin,
      alignment: alignment,
      decoration: BoxDecoration(

        color: backgroundColor ?? color ?? Colors.white,
        border: Border.all(
          width: borderWidth ?? 0.h,
          color: borderColor ??  Colors.transparent,
        ),
        borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: 0.10),
            offset: const Offset(0, 0),
            blurRadius: 20,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Padding(
        padding: padding ?? EdgeInsets.all(16.r),
        child: child,
      ),
    );
  }
}





class Custom12Blur4YContainer extends StatelessWidget {
  final Widget? child;
  final double? width;
  final double? height;
  final double? borderWidth;
  final Color? borderColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final Color? backgroundColor;
  final BoxShadow? boxShadow;
  final EdgeInsetsGeometry? margin;
  final AlignmentGeometry? alignment;

  const Custom12Blur4YContainer({
    super.key,
    this.child,
    this.width,
    this.height,
    this.borderWidth,
    this.borderColor,
    this.borderRadius,
    this.padding,
    this.color,
    this.backgroundColor,
    this.boxShadow,
    this.margin,
    this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height,
      margin: margin,
      alignment: alignment,
      decoration: BoxDecoration(

        color: backgroundColor ?? color ?? Colors.white,
        border: Border.all(
          width: borderWidth ?? 0.h,
          color: borderColor ??  Colors.transparent,
        ),
        borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: 0.12),
            offset: const Offset(0, 4),
            blurRadius: 12,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Padding(
        padding: padding ?? EdgeInsets.all(16.r),
        child: child,
      ),
    );
  }
}

