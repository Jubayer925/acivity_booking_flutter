import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../util/text_style/app_text_style.dart';

class OfferContainer extends StatelessWidget {
  final String text; // required text

  const OfferContainer({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFF4912E),
            Color(0xFFEC387D),
          ],
        ),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: AppTextStyle.regularBlack12().copyWith(
          color: Colors.white,
          fontSize: 7.sp,
        ),
      ),
    );
  }
}
