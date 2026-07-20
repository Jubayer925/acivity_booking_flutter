import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../util/text_style/app_text_style.dart';



class AnansPartnerCard extends StatelessWidget {
  final dynamic image;
  final String txt;
  const AnansPartnerCard({
    super.key, required this.image, required this.txt,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.only(right: 16),
      child: Container(
        width: 68.w,
        height: 94.h,
        color: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 56.h,
              width: 56.w,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(width: 0.75, color: Color(0xffefefef))
              ),
              child: CustomNetworkImage(imageUrl: image, height: double.infinity, width: double.infinity, fit: BoxFit.contain,borderRadius: 56.0,),
            ),
            SizedBox(height: 4.h,),
            Text(
              txt,
              maxLines: 2, overflow: TextOverflow.ellipsis,
              style: AppTextStyle.mediumBlack12().copyWith(
                color:  Color(0xff252C32),
                fontSize: 14.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

