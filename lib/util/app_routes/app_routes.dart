import 'package:fahader1/features/auth/view/screen/forgot_otp_verify.dart';
import 'package:fahader1/features/auth/view/screen/reset_pass_screen.dart';
import 'package:fahader1/features/auth/view/screen/sign_up_screen.dart';
import 'package:fahader1/features/bookings_and_gifts/view/screen/booking_and_gift_screen.dart';
import 'package:fahader1/features/bottom_nav/view/screen/bottom_nav_screen.dart';
import 'package:fahader1/features/checkout/view/screen/checkout_screen.dart';
import 'package:fahader1/features/checkout/view/screen/payment_screen.dart';
import 'package:fahader1/features/filter/view/screen/filter_screen.dart';
import 'package:fahader1/features/filter/view/screen/pop_filter_screen.dart';
import 'package:fahader1/features/home/view/screen/home_screen.dart';
import 'package:fahader1/features/home/view/screen/search_screen.dart';
import 'package:fahader1/features/home/view/widget/cat_filter.dart';
import 'package:fahader1/features/home/view/widget/city_filter.dart';
import 'package:fahader1/features/recipent/view/screen/redeem_girft2_screen.dart';
import 'package:fahader1/features/recipent/view/screen/redeem_girt_screen.dart';
import 'package:fahader1/features/view_details/view/screen/view_details_screen.dart';
import 'package:fahader1/features/profile/view/screen/add_child_screen.dart';
import 'package:fahader1/features/profile/view/screen/change_password_screen.dart';
import 'package:fahader1/features/profile/view/screen/child_profile_screen.dart';
import 'package:fahader1/features/profile/view/screen/edit_child_screen.dart';
import 'package:fahader1/features/profile/view/screen/edit_information_screen.dart';
import 'package:fahader1/features/profile/view/screen/language_screen.dart';
import 'package:fahader1/features/profile/view/screen/my_children_screen.dart';
import 'package:fahader1/features/profile/view/screen/verify_edit_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../../features/auth/view/screen/forgot_pass_screen.dart';
import '../../features/auth/view/screen/login_screen.dart';
import '../../features/auth/view/screen/verify_phone_screen.dart';
import '../../features/splash/view/screens/splash_screen.dart';






class AppRoutes {
  static int duration = 300;

  static final appRoutes = [

    /// ========================= Auth and Splash ===================
    defaultTransitionPage(name: SplashScreen.routeName, page: () => SplashScreen()),
    defaultTransitionPage(name: LoginScreen.routeName, page: () => LoginScreen()),
    defaultTransitionPage(name: SignupScreen.routeName, page: () => SignupScreen()),
    defaultTransitionPage(name: VerifyPhoneScreen.routeName, page: () => VerifyPhoneScreen()),
    defaultTransitionPage(name: ForgotPassScreen.routeName, page: () => ForgotPassScreen()),
    defaultTransitionPage(name: ForgotOtpVerifyScreen.routeName, page: () => ForgotOtpVerifyScreen()),
    defaultTransitionPage(name: ResetPassScreen.routeName, page: () => ResetPassScreen()),
    defaultTransitionPage(name: UserBottomNavScreen.routeName, page: () => UserBottomNavScreen()),
    defaultTransitionPage(name: LanguageScreen.routeName, page: () => LanguageScreen()),
    defaultTransitionPage(name: MyChildrenScreen.routeName, page: () => MyChildrenScreen()),
    defaultTransitionPage(name: ChildProfileScreen.routeName, page: () => ChildProfileScreen()),
    defaultTransitionPage(name: ChangePasswordScreen.routeName, page: () => ChangePasswordScreen()),
    defaultTransitionPage(name: EditInformationScreen.routeName, page: () => EditInformationScreen()),
    defaultTransitionPage(name: VerifyEditScreen.routeName, page: () => VerifyEditScreen()),
    defaultTransitionPage(name: AddChildScreen.routeName, page: () => AddChildScreen()),
    defaultTransitionPage(name: EditChildScreen.routeName, page: () => EditChildScreen()),
    defaultTransitionPage(name: BookingAndGiftScreen.routeName, page: () => BookingAndGiftScreen()),
    defaultTransitionPage(name: HomeScreen.routeName, page: () => HomeScreen()),
    //defaultTransitionPage(name: SinglePartnerScreen.routeName, page: () => SinglePartnerScreen()),

    defaultTransitionPage(name: PopFilter.routeName, page: () => PopFilter()),
    defaultTransitionPage(name: CatFilter.routeName, page: () => CatFilter()),
    //defaultTransitionPage(name: PartnerFilter.routeName, page: () => PartnerFilter()),
    defaultTransitionPage(name: CityFilter.routeName, page: () => CityFilter()),
    defaultTransitionPage(name: ViewDetailsScreen.routeName, page: () => ViewDetailsScreen()),
    defaultTransitionPage(name: CheckoutScreen.routeName, page: () => CheckoutScreen()),
    defaultTransitionPage(name: PaymentScreen.routeName, page: () => PaymentScreen()),
    defaultTransitionPage(name: RedeemGirtScreen.routeName, page: () => RedeemGirtScreen()),
    defaultTransitionPage(name: RedeemGift2Screen.routeName, page: () => RedeemGift2Screen()),
    defaultTransitionPage(name: FilterScreen.routeName, page: () => FilterScreen()),
    //defaultTransitionPage(name: ExploreByCityScreen.routeName, page: () => ExploreByCityScreen()),
    defaultTransitionPage(name: SearchScreen.routeName, page: () => SearchScreen()),



  ];
}




//
GetPage defaultTransitionPage({
  required String name,
  required GetPageBuilder page,
}) {
  return GetPage(
    name: name,
    page: page,
    transition: Transition.noTransition,
    transitionDuration: Duration(milliseconds: AppRoutes.duration),
  );
}

// for argument pass route
GetPage dynamicArgumentPage({
  required String name,
  required Widget Function(dynamic args) pageBuilder,
}) {
  return GetPage(
    name: name,
    page: () => pageBuilder(Get.arguments),
    transition: Transition.noTransition,
    transitionDuration: Duration(milliseconds: AppRoutes.duration),
  );
}
