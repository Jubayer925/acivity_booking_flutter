import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:fahader1/features/view_details/controller/details_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../favorite/view/widget/with_photo_activity_card.dart';

class RedeemDetailsPhotoCard extends StatelessWidget {
  final dynamic photoHeight;
  final String mainImage;
  final VoidCallback onShareTap;
  final String time;
  final String calender;
  final String classes;
  final String genders;
  final String coach;
  final String age;
  final String rating;
  final int totalStar;
  final String category;
  final String bookings;
  RedeemDetailsPhotoCard({super.key, required this.onShareTap, required this.time, required this.calender, required this.classes, required this.genders, required this.coach, required this.age, required this.rating, required this.totalStar, required this.category, required this.bookings, this.photoHeight, required this.mainImage});

  final DetailsController controller = Get.find<DetailsController>();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: CustomNetworkImage(
            imageUrl: mainImage, height: photoHeight?? 370.h, width: double.infinity, fit: BoxFit.cover,
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Image.asset(AppImages.blur, height: 172.h, width: double.infinity,fit: BoxFit.cover,),
        ),
        Positioned(
          top: 17,
          left: 18,
          right: 18,
          child: Row(
            children: [
              GestureDetector(
                  onTap: onShareTap,
                  child: SvgPicture.asset(AppImages.whiteShare, height: 24.h, width: 24.w,)),
              Spacer(),
              SvgPicture.asset(AppImages.whiteLove, height: 24.h, width: 24.w,)
            ],
          ),
        ),
        Positioned(
          bottom: 17,
          left: 18,
          right: 18,
          child: Column(
            children: [
              RowIconValues(
                icon1: AppImages.whiteClock,
                icon2: AppImages.whiteCalender,
                title1: time,
                title2: calender,
              ),
              SizedBox(height: 12.h,),
              RowIconValues(
                icon1: AppImages.whiteClasses,
                icon2: AppImages.whiteGender,
                title1: classes,
                title2: genders,
              ),
              SizedBox(height: 12.h,),
              RowIconValues(
                icon1: AppImages.whiteCoach,
                icon2: AppImages.whiteBirthday,
                title1: coach,
                title2: age,
              ),
              SizedBox(height: 20.h,),
              Row(
                children: [
                  Container(
                    height: 24.h,
                    decoration: BoxDecoration(
                      color: Color(0xff6B7280),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(padding: EdgeInsets.all(8), child: Center(
                      child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [ Text(
                            rating,
                            style: AppTextStyle.mediumBlack12().copyWith(
                              color: Colors.white,
                              fontSize: 10.sp,
                            ),
                          ),
                            SizedBox(width: 4.w,),
                            ListView.builder(
                              scrollDirection: Axis.horizontal,
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: totalStar,
                              itemBuilder: (context, index) {

                                return Padding(padding: EdgeInsets.only(left: 0), child: SvgPicture.asset(
                                  AppImages.whiteStar, height: 12.h, width: 12.w,
                                ),);
                              },
                            ),
                          ]
                      ),
                    ),),
                  ),
                  SizedBox(width: 4.w,),
                  Container(
                    height: 24.h,
                    decoration: BoxDecoration(
                      color: Color(0xff6B7280),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 8),
                      child: Center(
                        child: Text(
                          category,
                          style: AppTextStyle.mediumBlack12().copyWith(
                            color: Colors.white,
                            fontSize: 10.sp,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 4.w,),
                  Container(
                    height: 24.h,
                    decoration: BoxDecoration(
                      color: Color(0xff6B7280),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 8),
                      child: Center(
                        child: Text(
                          bookings,
                          style: AppTextStyle.mediumBlack12().copyWith(
                            color: Colors.white,
                            fontSize: 10.sp,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Spacer(),
                  Image.asset(AppImages.uk, height: 24.h, width: 24.w)
                ],
              ),



            ],
          ),
        )
      ],
    );
  }
}
