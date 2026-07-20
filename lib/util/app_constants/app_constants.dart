


class AppConstants {
  static const String appName = 'QUICC';
  static const double appVersion = 1.0;
  // static const AppMode appMode = AppMode.release;
  static const String fontFamily = 'Exo';
  static const String baseUrl = 'https://anansa-staging-27502901.dev.odoo.com/api';
  static const String imageBase = 'https://anansa-staging-27502901.dev.odoo.com';

  static const String signIn = '/auth/login';
  static const String signUp = '/auth/pre_signup';
  static const String signUpOtpVerify = '/signup/verify_otp';
  static const String forgotPassword = '/reset_password/request_otp';
  static const String forgotOtpVerify = '/reset_password/verify_otp';
  static const String resetNewPass = '/reset_password/set_new';
  static const String changePassword = '/auth/change_password';

  static const String getHome = '/home?city_id=';
  static const String userHome = '/home/user';
  static const String partnerDetails = '/service_provider/';
  static const String getFavourites = '/favorite_activities';
  static const String addFavourite = '/favorite_activities/add';
  static const String removeFavourite = '/favorite_activities/remove';
  static const String getAllChild = '/parent_profile/all_child';
  static const String addChild = '/parent_profile/add_child';
  static const String getProfile = '/parent_profile';
  static const String editProfile = '/parent_profile/edit_info';
  static const String getBookings = '/my/bookings/';
  static const String getGifts = '/my/bookings/gifts';
  static const String getChildProfile = '/child_profile/';
  static const String exploreByCat = '/service_category/';
  static const String exploreByCity = '/service_city/';
  static const String serviceDetails = '/service/';
  static const String redeemDetails = '/gift/redeem/GA00005YA51218';
  static const String redeemGift = '/gift/redeem/confirm';
  static const String searchProducts = '/all_products?keyword=';

  static const String exploreServiceSnippet = '/service_snippet/';
  static const String addCart = '/cart/add';
  static const String cartRemove = '/cart/remove';
  static const String giftCartAdd = '/cart/send_gift';
  static const String giftChekout = '/gift/checkout';
  static const String getCartDetails = '/cart';
  static const String getChildForCart = '/cart/children';
  static const String tagChild = '/cart/tag_child';
  static const String cartCheckout = '/cart/checkout';
  static const String clearCart = '/cart/clear';
  static const String redeem = '/cart/redeem_rewards';
  static const String applyDiscount = '/cart/apply_gift_card_discount';
  static const String paymentConfirm = '/payment';
  static const String editChild = '/child_profile/edit_info';
  static const String deleteAccount = '/auth/delete_account';
  static const String parentEditVerifyOtp = '/parent_profile/edit_info/verify_otp';



  // user role
  static const String userRole = 'user_role';


  // Shared Key
  static const String token = 'token';
  static const String userId = 'user_id';
  static const String cityId = 'cityId';
  static const String cityName = "cityName";
  static const String isLogIn = 'is_login';
  static const String langSkip = 'lang_skip';
  static const String guestId = 'guest_id';
  static const String kKeyIsFirstTime = "firstTime";



}