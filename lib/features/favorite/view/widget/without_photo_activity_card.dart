import 'package:fahader1/features/favorite/view/widget/with_photo_activity_card.dart';
import 'package:fahader1/features/home/controller/home_controller.dart';
import 'package:fahader1/features/view_details/controller/details_controller.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:fahader1/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../common/button/gift_button.dart';
import '../../../../common/widgets/custom_network_image.dart';
import '../../../../common/widgets/gradient_text.dart';
import '../../../view_details/view/screen/view_details_screen.dart';
import '../../controller/favourite_controller.dart';

class WithoutPhotoActivityCard extends StatefulWidget {
  final bool isFav;
  final String id;
  final String supportLanguage;
  final VoidCallback onShareTap;
  final VoidCallback? onLoveTap;
  final dynamic loveLog;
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
  final String title;
  final String instituteName;
  final String houseName;
  final String location;
  final dynamic logo;
  final String finalPrice;
  final String mainPrice;

  WithoutPhotoActivityCard({
    super.key,
    required this.onShareTap,
    required this.time,
    required this.calender,
    required this.classes,
    required this.genders,
    required this.coach,
    required this.age,
    required this.rating,
    required this.totalStar,
    required this.category,
    required this.bookings,
    required this.title,
    required this.instituteName,
    required this.houseName,
    required this.location,
    required this.logo,
    required this.finalPrice,
    required this.mainPrice,
    this.loveLog,
    this.onLoveTap,
    required this.supportLanguage,
    required this.id,
    required this.isFav,
  });

  @override
  State<WithoutPhotoActivityCard> createState() => _WithoutPhotoActivityCardState();
}

class _WithoutPhotoActivityCardState extends State<WithoutPhotoActivityCard> {
  final DetailsController detailsController = Get.find<DetailsController>();
  final HomeController homeController = Get.find<HomeController>();
  final FavouriteController favouriteController = Get.find<FavouriteController>();

  late bool favInfo;

  @override
  void initState() {
    super.initState();
    favInfo = widget.isFav; // initialize once
  }

  @override
  void didUpdateWidget(covariant WithoutPhotoActivityCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isFav != widget.isFav) {
      favInfo = widget.isFav; // update when parent sends new value
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(ViewDetailsScreen.routeName);
        detailsController.getServiceDetailsData(widget.id, homeController.userId.value.toString());
      },
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xffF9F9F9),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(width: 1, color: Color(0xffB3BAC5)),
        ),
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipOval(
                    child: CustomNetworkImage(
                      imageUrl: widget.logo,
                      height: 40.h,
                      width: 40.w,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: AppTextStyle.boldBlack12().copyWith(
                              color: Color(0xff252C32), fontSize: 16.sp),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          widget.instituteName,
                          style: AppTextStyle.regularBlack12().copyWith(
                              color: Color(0xff6B7280), fontSize: 14.sp),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10.w),
                  GestureDetector(
                    onTap: widget.onShareTap,
                    child: SvgPicture.asset(
                      AppImages.blackShare,
                      height: 24.h,
                      width: 24.w,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        favInfo = !favInfo; // toggle heart
                      });

                      if (favInfo) {
                        favouriteController.addFavInfo(activityId: widget.id);
                      } else {
                        favouriteController.removeFavInfo(activityId: widget.id);
                      }

                      if (widget.onLoveTap != null) widget.onLoveTap!();
                    },
                    child: SvgPicture.asset(
                      favInfo ? AppImages.loveFill : AppImages.love,
                      height: 24.h,
                      width: 24.w,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4.h),
              Row(
                children: [
                  SvgPicture.asset(
                    AppImages.blackBuilding,
                    height: 20.h,
                    width: 20.w,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    widget.houseName,
                    style: AppTextStyle.regularBlack12()
                        .copyWith(color: Color(0xff4a4a4a), fontSize: 14.sp),
                  ),
                ],
              ),
              SizedBox(height: 4.h),
              Row(
                children: [
                  SvgPicture.asset(
                    AppImages.grayLocation,
                    height: 20.h,
                    width: 20.w,
                  ),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: Text(
                      widget.location,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.regularBlack12()
                          .copyWith(color: Color(0xff4a4a4a), fontSize: 14.sp),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              RowIconValues(
                color: Color(0xff4a4a4a),
                icon1: AppImages.blackClock,
                icon2: AppImages.blackCalender,
                title1: widget.time,
                title2: widget.calender,
              ),
              SizedBox(height: 12.h),
              RowIconValues(
                color: Color(0xff4a4a4a),
                icon1: AppImages.blackClasses,
                icon2: AppImages.blackGender,
                title1: widget.classes,
                title2: widget.genders,
              ),
              SizedBox(height: 12.h),
              RowIconValues(
                color: Color(0xff4a4a4a),
                icon1: AppImages.blackCoach,
                icon2: AppImages.blackBirthday,
                title1: widget.coach,
                title2: widget.age,
              ),
              SizedBox(height: 12.h),
              SizedBox(
                height: 24.h,
                width: double.infinity,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 24.h,
                          decoration: BoxDecoration(
                            color: Color(0xffB3B3B3).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Center(
                              child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      widget.rating,
                                      style: AppTextStyle.mediumBlack12()
                                          .copyWith(
                                          color: Color(0xff4a4a4a),
                                          fontSize: 10.sp),
                                    ),
                                    SizedBox(width: 4.w),
                                    ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemCount: widget.totalStar,
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: EdgeInsets.only(left: 0),
                                          child: SvgPicture.asset(
                                            AppImages.blackStar,
                                            height: 12.h,
                                            width: 12.w,
                                          ),
                                        );
                                      },
                                    ),
                                  ]),
                            ),
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Container(
                          height: 24.h,
                          decoration: BoxDecoration(
                            color: Color(0xffB3B3B3).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Center(
                              child: Text(
                                widget.category,
                                style: AppTextStyle.mediumBlack12()
                                    .copyWith(color: Color(0xff4a4a4a), fontSize: 10.sp),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Container(
                          height: 24.h,
                          decoration: BoxDecoration(
                            color: Color(0xffB3B3B3).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Center(
                              child: Text(
                                widget.bookings,
                                style: AppTextStyle.mediumBlack12()
                                    .copyWith(color: Color(0xff4a4a4a), fontSize: 10.sp),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 4.w),
                        if (widget.supportLanguage == "English" ||
                            widget.supportLanguage == "Arabic & English")
                          Image.asset(AppImages.uk, height: 24.h, width: 24.w),
                        SizedBox(width: 4.w),
                        if (widget.supportLanguage == "Arabic" ||
                            widget.supportLanguage == "Arabic & English")
                          Image.asset(AppImages.roundSaudi, height: 24.h, width: 24.w),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Row(
                      children: [
                        SvgPicture.asset(AppImages.priceIcon, height: 32.h, width: 32.w),
                        SizedBox(width: 2.w),
                        CustomGradientText(
                          text: widget.finalPrice,
                          wight: FontWeight.w700,
                          size: 24.sp,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10.w),
                  if (widget.mainPrice.toString() != "" &&
                      widget.mainPrice.toString() != "0.0" &&
                      widget.mainPrice.toString() != "0.00")
                    Stack(
                      children: [
                        Directionality(
                          textDirection: TextDirection.ltr,
                          child: Row(
                            children: [
                              SvgPicture.asset(AppImages.blackPriceIcon, height: 24.h, width: 24.w),
                              SizedBox(width: 2.w),
                              Text(
                                widget.mainPrice,
                                style: AppTextStyle.boldBlack12().copyWith(
                                  color: Color(0xff252C32),
                                  fontSize: 20.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          top: 0,
                          child: Center(
                            child: Image.asset(
                              AppImages.priceCrossLine,
                              height: 2.h,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Expanded(
                    child: GiftButton(
                      title: "Gift".tr,
                      onTap: () {
                        Get.toNamed(ViewDetailsScreen.routeName);
                        detailsController.getServiceDetailsData(
                            widget.id, homeController.userId.value.toString());
                      },
                      icon: AppImages.whiteGift,
                    ),
                  ),
                  SizedBox(width: 18.w),
                  Expanded(
                    child: GiftButton(
                      title: "Book Now".tr,
                      onTap: () {
                        Get.toNamed(ViewDetailsScreen.routeName);
                        detailsController.getServiceDetailsData(
                            widget.id, homeController.userId.value.toString());
                      },
                      defaultIcon: Icon(
                        Icons.arrow_forward_ios_outlined,
                        size: 10,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
