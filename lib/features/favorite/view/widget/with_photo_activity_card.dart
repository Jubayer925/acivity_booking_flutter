import 'package:fahader1/common/button/gift_button.dart';
import 'package:fahader1/common/button/offer_container.dart';
import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:fahader1/common/widgets/gradient_text.dart';
import 'package:fahader1/features/favorite/controller/favourite_controller.dart';
import 'package:fahader1/features/home/controller/home_controller.dart';
import 'package:fahader1/features/view_details/controller/details_controller.dart';
import 'package:fahader1/features/view_details/view/screen/view_details_screen.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../../util/text_style/app_text_style.dart';

class WithPhotoActivityCard extends StatefulWidget {
  final bool isFav;
  final String offer;
  final String supportLanguage;
  final String id;
  final VoidCallback onShareTap;
  final VoidCallback? onLoveTap;
  final dynamic mainImage;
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

  WithPhotoActivityCard({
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
    this.mainImage,
    this.onLoveTap,
    required this.id,
    required this.supportLanguage,
    required this.offer,
    required this.isFav,
  });

  @override
  State<WithPhotoActivityCard> createState() => _WithPhotoActivityCardState();
}

class _WithPhotoActivityCardState extends State<WithPhotoActivityCard> {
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
  void didUpdateWidget(covariant WithPhotoActivityCard oldWidget) {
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
        detailsController.selectedItemCount.value = 1;
        detailsController.getServiceDetailsData(
          widget.id,
          homeController.userId.value.toString(),
        );
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Color(0xffEDEDED), width: 1.w),
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: CustomNetworkImage(
                      imageUrl: widget.mainImage,
                      height: 370.h,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Image.asset(
                      AppImages.blur,
                      height: 172.h,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 17,
                    left: 18,
                    right: 18,
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: widget.onShareTap,
                          child: SvgPicture.asset(
                            AppImages.whiteShare,
                            height: 24.h,
                            width: 24.w,
                          ),
                        ),
                        Spacer(),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              favInfo = !favInfo; // toggle icon
                            });

                            if (favInfo) {
                              favouriteController.addFavInfo(
                                  activityId: widget.id.toString());
                            } else {
                              favouriteController.removeFavInfo(
                                  activityId: widget.id.toString());
                            }
                          },
                          child: SvgPicture.asset(
                            favInfo ? AppImages.loveFill : AppImages.whiteLove,
                            height: 24.h,
                            width: 24.w,
                          ),
                        ),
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
                          title1: widget.time,
                          title2: widget.calender,
                        ),
                        SizedBox(height: 12.h),
                        RowIconValues(
                          icon1: AppImages.whiteClasses,
                          icon2: AppImages.whiteGender,
                          title1: widget.classes,
                          title2: widget.genders,
                        ),
                        SizedBox(height: 12.h),
                        RowIconValues(
                          icon1: AppImages.whiteCoach,
                          icon2: AppImages.whiteBirthday,
                          title1: widget.coach,
                          title2: widget.age,
                        ),
                        SizedBox(height: 20.h),
                        SizedBox(
                          height: 24,
                          width: double.infinity,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    height: 24.h,
                                    decoration: BoxDecoration(
                                      color: Color(0xff6B7280),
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
                                                color: Colors.white,
                                                fontSize: 10.sp,
                                              ),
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
                                                    AppImages.whiteStar,
                                                    height: 12.h,
                                                    width: 12.w,
                                                  ),
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 4.w),
                                  Container(
                                    height: 24.h,
                                    decoration: BoxDecoration(
                                      color: Color(0xff6B7280),
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 8),
                                      child: Center(
                                        child: Text(
                                          widget.category,
                                          style: AppTextStyle.mediumBlack12()
                                              .copyWith(
                                            color: Colors.white,
                                            fontSize: 10.sp,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 4.w),
                                  Container(
                                    height: 24.h,
                                    decoration: BoxDecoration(
                                      color: Color(0xff6B7280),
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 8),
                                      child: Center(
                                        child: Text(
                                          widget.bookings,
                                          style: AppTextStyle.mediumBlack12()
                                              .copyWith(
                                            color: Colors.white,
                                            fontSize: 10.sp,
                                          ),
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
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyle.semiBoldBlack12().copyWith(
                                  color: Color(0xff252C32),
                                  fontSize: 12.sp,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                widget.instituteName,
                                style: AppTextStyle.semiBoldBlack12().copyWith(
                                  color: Color(0xff252C32),
                                  fontSize: 10.sp,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Row(
                                children: [
                                  SvgPicture.asset(
                                    AppImages.homeBuilding,
                                    height: 16.h,
                                    width: 16.w,
                                  ),
                                  SizedBox(width: 8.w),
                                  Text(
                                    widget.houseName,
                                    style: AppTextStyle.mediumBlack12().copyWith(
                                      color: Color(0xff252C32),
                                      fontSize: 10.sp,
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  SvgPicture.asset(
                                    AppImages.grayLocation,
                                    height: 16.h,
                                    width: 16.w,
                                  ),
                                  SizedBox(width: 8.w),
                                  Expanded(
                                    child: Text(
                                      widget.location,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyle.mediumBlack12().copyWith(
                                        color: Color(0xff252C32),
                                        fontSize: 10.sp,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 4.w),
                        ClipOval(
                          child: CustomNetworkImage(
                            imageUrl: widget.logo,
                            height: 36.h,
                            width: 36.w,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 0.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (widget.offer.toString() != "")
                          OfferContainer(text: widget.offer.toString()),
                      ],
                    ),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            AppImages.priceIcon,
                            height: 32.h,
                            width: 32.w,
                          ),
                          SizedBox(width: 2.w),
                          CustomGradientText(
                            text: widget.finalPrice,
                            wight: FontWeight.w700,
                            size: 24.sp,
                          ),
                          SizedBox(width: 12.w),
                          if (widget.mainPrice.toString() != "" &&
                              widget.mainPrice.toString() != "0.0" &&
                              widget.mainPrice.toString() != "0.00")
                            Stack(
                              children: [
                                Row(
                                  children: [
                                    SvgPicture.asset(
                                      AppImages.blackPriceIcon,
                                      height: 24.h,
                                      width: 24.w,
                                    ),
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
                                  widget.id,
                                  homeController.userId.value.toString());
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
                                  widget.id,
                                  homeController.userId.value.toString());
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
              )
            ],
          ),
        ),
      ),
    );
  }
}


class RowIconValues extends StatelessWidget {
  final Color? color;
  final dynamic icon1;
  final String title1;
  final dynamic icon2;
  final String title2;

  const RowIconValues({
    super.key,
    required this.icon1,
    required this.title1,
    required this.icon2,
    required this.title2,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        /// LEFT SIDE
        Expanded(
          child: Row(
            children: [
              SvgPicture.asset(icon1, height: 20.h, width: 20.w),
              SizedBox(width: 8.w),
              Text(
                title1,
                style: AppTextStyle.mediumBlack12().copyWith(
                  color: color ?? AppColors.whiteColor,
                  fontSize: 12.sp,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          width: 50.w,
        ),

        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset(icon2, height: 20.h, width: 20.w),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  title2,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.mediumBlack12().copyWith(
                    color: color ?? AppColors.whiteColor,
                    fontSize: 12.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
