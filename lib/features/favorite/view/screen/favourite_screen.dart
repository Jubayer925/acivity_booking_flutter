import 'package:fahader1/common/widgets/custom_app_bar.dart';
import 'package:fahader1/features/favorite/controller/favourite_controller.dart';
import 'package:fahader1/features/favorite/view/widget/without_photo_activity_card.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/skeleton.dart';
import '../../../../util/app_constants/app_constants.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../widget/with_photo_activity_card.dart';

class FavouriteScreen extends StatelessWidget {
  static const String routeName = '/favourite_screen';
   FavouriteScreen({super.key});

   final FavouriteController controller = Get.find<FavouriteController>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          CustomAppBar(title: "Favourite Activities".tr, isBack: false,),
          SizedBox(height: 30.h,),
          Expanded(
            child: Obx( () {
              return controller.isLoading.value == true? FullScreenSkeleton() :
            Column(
              children: [
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          "${"Your Favourite Activities".tr} (${controller.favouriteModel?.activities?.length.toString() ?? 0})",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.semiBoldBlack12().copyWith(
                            color: Color(0xff000080),
                            fontSize: 19.sp,
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w,),
                      Obx(() => GestureDetector(
                        onTap: (){
                          controller.toggleType("withoutPhoto");
                        },
                        child: SvgPicture.asset(
                          controller.selectedType.value == "withPhoto"?
                          AppImages.withoutPhotoIcon : AppImages.withoutPhotoFillIcon,
                          height: 32.h,
                          width: 32.w,
                        ),
                      )),
                      SizedBox(width: 8.w,),
                      Obx(() => GestureDetector(
                        onTap: (){
                          controller.toggleType("withPhoto");
                        },
                        child: SvgPicture.asset(
                          controller.selectedType.value == "withoutPhoto"?
                          AppImages.withPhotoIcon : AppImages.withPhotoFillIcon,
                          height: 32.h,
                          width: 32.w,
                        ),
                      )),
                    ],
                  ),
                ),
                Expanded(child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: SingleChildScrollView(
                  child: ListView.builder(
                    padding: EdgeInsets.only(top: 12),
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: controller.favouriteModel?.activities?.length ?? 0,
                    itemBuilder: (context, index) {

                      final data = controller.favouriteModel?.activities?[index];

                      return Obx( () => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: controller.selectedType.value == "withPhoto"? WithPhotoActivityCard(
                          id: data?.id?.toString() ??"",
                          isFav: true,
                          onShareTap: () {},
                          onLoveTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Removing ...")));
                            controller.removeFavInfo(activityId: data?.id.toString()?? "");
                          },
                          mainImage: "${AppConstants.imageBase}${data?.imageUrl?.toString()?? ""}",
                          time: "${data?.serviceHourDuration.toString()} ${"Hours".tr}",
                          calender: data?.pricingType?.toString() ?? "",
                          classes: "${data?.numberOfClass.toString()??""} ${"Classes".tr}",
                          genders: data?.childGender?.toString()??"",
                          coach: data?.instructorGender?.toString()??"",
                          age: data?.age?.toString() ??"",
                          rating: data?.ratingAvg?.toString() ?? "",
                          totalStar: data?.ratingAvg?.toInt() ?? 0,
                          category: data?.tags?[0].toString() ?? "",
                          bookings: "${"Bookings".tr} ${data?.bookings?.toString()??""}",
                          title: data?.name.toString() ?? "",
                          instituteName: data?.serviceProvider?.toString()?? "",
                          houseName: data?.city?.toString() ?? "",
                          location: data?.serviceLocation?.toString()??"",
                          logo: "${AppConstants.imageBase}${data?.serviceProviderIcon.toString()}",
                          finalPrice: data?.price?.toString()?? "",
                          mainPrice: data?.regularPrice?.toString()??"",
                          supportLanguage: data?.language.toString()??"",
                          offer: data?.offer.toString()??"",
                        ) :
                            WithoutPhotoActivityCard(
                              isFav: true,
                              id: data?.id?.toString() ??"",
                              onShareTap: () {},
                              onLoveTap: () {
                                // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Removing ...")));
                                // controller.removeFavInfo(activityId: data?.id.toString()?? "");
                              },
                              time: "${data?.serviceHourDuration.toString()} ${"Hours".tr}",
                              calender: data?.pricingType?.toString() ?? "",
                              classes: "${data?.numberOfClass.toString()??""} ${"Classes".tr}",
                              genders: data?.childGender?.toString()??"",
                              coach: data?.instructorGender?.toString()??"",
                              age: data?.age?.toString() ??"",
                              rating: data?.ratingAvg?.toString() ?? "",
                              totalStar: data?.ratingAvg?.toInt() ?? 0,
                              category: data?.tags?[0].toString() ?? "",
                              bookings: "${"Bookings".tr} ${data?.bookings?.toString()??""}",
                              title: data?.name.toString() ?? "",
                              instituteName: data?.serviceProvider?.toString()?? "",
                              houseName: data?.city?.toString() ?? "",
                              location: data?.serviceLocation?.toString()??"",
                              logo: "${AppConstants.imageBase}${data?.serviceProviderIcon.toString()}",
                              finalPrice: data?.price?.toString()?? "",
                              mainPrice: data?.regularPrice?.toString()??"",
                              supportLanguage: data?.language.toString()??"",

                            )
                        ,
                      ));
                    },
                  ),

                ),)),
                SizedBox(height: 20.h,),
              ],
            );})


          )
        ],
      )),
    );
  }
}

