import 'package:fahader1/common/button/offer_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../common/widgets/gradient_text.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';



class PriceRow extends StatelessWidget {
  final String offer;
  final String finalPrice;
  final String mainPrice;
  const PriceRow({
    super.key, required this.finalPrice, required this.mainPrice, required this.offer,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Directionality(
            textDirection: TextDirection.ltr,
            child:Row(
          children: [
            SvgPicture.asset(AppImages.priceIcon, height: 20.h, width: 20.w,),
            SizedBox(width: 2.w,),
            CustomGradientText(text: finalPrice, wight: FontWeight.w700, size: 18.sp,),
            SizedBox(width: 8.w,),
          ],
        )),

        (mainPrice.toString() == "" || mainPrice.toString() == "0.0" || mainPrice.toString() == "0.00") ? SizedBox() :
        Stack(
          children: [
            Directionality(
                textDirection: TextDirection.ltr,
                child:Row(
              children: [
                SvgPicture.asset(AppImages.blackPriceIcon, height: 20.h, width: 20.w,),
                SizedBox(width: 2.w,),
                Text(
                  mainPrice,
                  style: AppTextStyle.boldBlack12().copyWith(
                    color: Color(0xff252C32),
                    fontSize: 18.sp,
                  ),
                ),
              ],
            )),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              top: 0,
              child: Center(
                child: Image.asset(AppImages.priceCrossLine, height: 2.h, width: double.infinity, fit: BoxFit.cover,),
              ),
            )
          ],
        ),
        SizedBox(width: 10.w,),
        offer.toString() ==""? SizedBox() : OfferContainer(text: offer),
      ],
    );
  }
}

