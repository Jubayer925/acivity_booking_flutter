import 'package:fahader1/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';

import '../../util/app_colors/app_colors.dart';


class CustomGradientText extends StatelessWidget {
  final dynamic size;
  final FontWeight wight;
  final String text;
  const CustomGradientText({super.key, required this.text, this.size, required this.wight});

  @override
  Widget build(BuildContext context) {
    return GradientText(
      text: text,
      gradient: const LinearGradient(
        colors: [
          Color(0xFFF4912E),
          Color(0xFFEC387D),
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
      style: AppTextStyle.mediumBlack12().copyWith(
        fontSize: size,
        fontWeight: wight,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
