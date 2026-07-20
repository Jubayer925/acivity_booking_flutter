import 'package:fahader1/features/bookings_and_gifts/controller/bookings_controller.dart';
import 'package:fahader1/features/bookings_and_gifts/view/screen/booking_and_gift_screen.dart';
import 'package:fahader1/features/favorite/controller/favourite_controller.dart';
import 'package:fahader1/features/favorite/view/screen/favourite_screen.dart';
import 'package:fahader1/features/home/controller/home_controller.dart';
import 'package:fahader1/features/home/view/screen/home_screen.dart';
import 'package:fahader1/features/profile/view/screen/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../../util/app_colors/app_colors.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../common/widgets/unauthorized_dialogue.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../../util/text_style/app_text_style.dart';

class UserBottomNavController extends GetxController {
  final FavouriteController favouriteController = Get.find<FavouriteController>();
  int selectedIndex = 0;

  void setModeSelectedIndex(int index) {
    selectedIndex = 0;
    update();
  }

  var userType = "".obs;
  void loadUserType() async {
    userType.value = await SharedPreferencesClass.getValue('user_type') ?? "";
  }

  @override
  void onInit() {
    // TODO: implement onInit
    loadUserType();
    super.onInit();
  }

  void setSelectedIndex(int index) {
    if (userType.value == "guest" && index != 0) {
      Get.dialog(
        const GuestAccessDialog(),
        barrierDismissible: true,
      );
      return;
    }


    selectedIndex = index;
    if (index == 2) {
      favouriteController.getAllFavouriteData();
    } else if(index == 1) {
      final BookingsController bookingsController = Get.find<BookingsController>();
      bookingsController.getBookingsData("current");
    } else if(index == 0) {
      if (userType.value != "guest") {
        final HomeController homeController = Get.find<HomeController>();
        homeController.getUserHomeData();
      }
    }
    update();
  }

  void resetToHome() {
    selectedIndex = 0;
    update();
  }

  Widget buildBottomNavBar(BuildContext context) {
    return Container(
      height: 90.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4B4B4B).withValues(alpha: 0.10),
            offset: const Offset(0, -3),
            blurRadius: 28,
            spreadRadius: 0,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.whiteColor,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedFontSize: 12.sp,
          unselectedFontSize: 12.sp,
          selectedItemColor: AppColors.primaryColor,
          selectedLabelStyle: AppTextStyle.style(
            fontWeight: FontWeight.w600,
            foreground: Paint()..shader = AppColors.textLinearGradient,
            fontSize: 10.sp,
          ),
          unselectedLabelStyle: AppTextStyle.style(
            fontWeight: FontWeight.w400,
            color: Color(0xff636F85),
            fontSize: 10.sp,
          ),
          currentIndex: selectedIndex,
          onTap: (index) => setSelectedIndex(index),
          items: [
            _buildNavItem(
              icon: AppImages.home,
              activeIcon: AppImages.homeFill,
              label: 'Home'.tr,
              isSelected: selectedIndex == 0,
            ),
            _buildNavItem(
              icon: AppImages.booking,
              activeIcon: AppImages.bookingFill,
              label: 'Bookings'.tr,
              isSelected: selectedIndex == 1,
            ),
            _buildNavItem(
              icon: AppImages.favourite,
              activeIcon: AppImages.favouriteFill,
              label: 'Favourites'.tr,
              isSelected: selectedIndex == 2,
            ),
            _buildNavItem(
              icon: AppImages.profile,
              activeIcon: AppImages.profileFill,
              label: 'Profile'.tr,
              isSelected: selectedIndex == 3,
            ),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem({
    required String icon,
    required String activeIcon,
    required String label,
    required bool isSelected,
  }) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.only(top: 6),
        child: SvgPicture.asset(
          icon,
          height: 24.h,
          width: 24.w,
        ),
      ),
      activeIcon: Padding(
        padding: const EdgeInsets.only(top: 6),
        child: SvgPicture.asset(
          activeIcon,
          height: 24.h,
          width: 24.w,
        ),
      ),
      label: label,
    );
  }

  Widget getCurrentScreen() {
    switch (selectedIndex) {
      case 0:
        return HomeScreen();
      case 1:
        return BookingAndGiftScreen();
      case 2:
        return FavouriteScreen();
      case 3:
        return ProfileScreen();
      default:
        return Container();
    }
  }
}