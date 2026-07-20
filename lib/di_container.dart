import 'package:dio/dio.dart';
import 'package:fahader1/features/auth/controller/login_controller.dart';
import 'package:fahader1/features/auth/controller/sign_up_controller.dart';
import 'package:fahader1/features/auth/controller/verify_phone_controller.dart';
import 'package:fahader1/features/auth/data/repository/sign_up_repo.dart';
import 'package:fahader1/features/bookings_and_gifts/controller/bookings_controller.dart';
import 'package:fahader1/features/bookings_and_gifts/data/repository/booking_reopsitory.dart';
import 'package:fahader1/features/bottom_nav/controller/bottom_nav_controller.dart';
import 'package:fahader1/features/checkout/data/repo/cart_repo.dart';
import 'package:fahader1/features/favorite/controller/favourite_controller.dart';
import 'package:fahader1/features/favorite/data/repository/favourite_repo.dart';
import 'package:fahader1/features/filter/controller/filter_controller.dart';
import 'package:fahader1/features/gift/controller/gift_controller.dart';
import 'package:fahader1/features/gift/data/repo/gift_repo.dart';
import 'package:fahader1/features/home/controller/explore_by_category_controller.dart';
import 'package:fahader1/features/home/controller/explore_city_controller.dart';
import 'package:fahader1/features/home/controller/home_controller.dart';
import 'package:fahader1/features/home/controller/partner_controller.dart';
import 'package:fahader1/features/home/controller/search_product_controller.dart';
import 'package:fahader1/features/home/data/repository/home_repo.dart';
import 'package:fahader1/features/home/data/repository/partner_repo.dart';
import 'package:fahader1/features/profile/controller/add_child_controller.dart';
import 'package:fahader1/features/profile/controller/change_password_controller.dart';
import 'package:fahader1/features/profile/controller/child_profile_controller.dart';
import 'package:fahader1/features/profile/controller/edit_information_controller.dart';
import 'package:fahader1/features/profile/controller/language_controller.dart';
import 'package:fahader1/features/profile/data/repository/change_pass_repository.dart';
import 'package:fahader1/features/profile/data/repository/child_repository.dart';
import 'package:fahader1/features/profile/data/repository/profile_repo.dart';
import 'package:fahader1/features/recipent/controller/redeem_gift_controller.dart';
import 'package:fahader1/features/recipent/data/repo/recipent_repo.dart';
import 'package:fahader1/features/view_details/controller/details_controller.dart';
import 'package:fahader1/features/view_details/data/repo/service_repo.dart';
import 'package:fahader1/util/app_constants/app_constants.dart';
import 'package:fahader1/util/helper/sharepreference_class.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/network/remote/dio/dio_client.dart';
import 'core/network/remote/dio/logging_interceptor.dart';
import 'features/auth/data/repository/sign_in_repo.dart';
import 'features/checkout/controller/check_out_controller.dart';
import 'features/profile/controller/profile_controller.dart';
import 'features/splash/controller/splash_controller.dart';



final sl = GetIt.instance;

Future<void> init() async {

  /// Core
  sl.registerLazySingleton(() => DioClient(AppConstants.baseUrl, sl(), loggingInterceptor: sl(), sharedPreferences: sl()));

  /// Repository
  sl.registerLazySingleton(() => SignInRepo(dioClient: sl(), sharedPreferencesClass: sl()));
  sl.registerLazySingleton(() => HomeRepo(dioClient: sl()));
   sl.registerLazySingleton(() => SignUpRepo(dioClient: sl(), sharedPreferencesClass: sl()));
   sl.registerLazySingleton(() => ChangePassRepo(dioClient: sl(), sharedPreferencesClass: sl()));
   sl.registerLazySingleton(() => PartnersRepo(dioClient: sl()));
   sl.registerLazySingleton(() => FavouriteRepo(dioClient: sl()));
   sl.registerLazySingleton(() => ChildRepo(dioClient: sl()));
  sl.registerLazySingleton(() => ProfileRepo(dioClient: sl(),));
  sl.registerLazySingleton(() => BookingRepo(dioClient: sl(),));
  sl.registerLazySingleton(() => ServiceRepo(dioClient: sl(),));
  sl.registerLazySingleton(() => RecipientRepo(dioClient: sl(),));
  sl.registerLazySingleton(() => CartRepo(dioClient: sl(),));
  sl.registerLazySingleton(() => GiftRepo(dioClient: sl(),));
  
  

  /// Controller
  Get.lazyPut(() => SplashController(),fenix: true);
  Get.lazyPut(() => LoginController(dioClient: sl(), signInRepo: sl(),sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => SignupController(dioClient: sl(), signUpRepo: sl(),sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => VerifyPhoneController(signUpRepo: sl(), dioClient: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => UserBottomNavController(),fenix: true);
  Get.lazyPut(() => ProfileController(dioClient: sl(), profileRepo: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => LanguageController(),fenix: true);
  Get.lazyPut(() => ChildProfileController(dioClient: sl(), childRepo: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => ChangePasswordController(changePassRepo: sl(), dioClient: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => EditInformationController(),fenix: true);
  Get.lazyPut(() => FilterController(),fenix: true);
  Get.lazyPut(() => UserBottomNavController(),fenix: true);
  Get.lazyPut(() => ExploreByCityController(dioClient: sl(), homeRepo: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => FavouriteController(dioClient: sl(), favouriteRepo: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => BookingsController(dioClient: sl(), bookingRepo: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => HomeController(dioClient: sl(), homeRepo: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => AddChildController(dioClient: sl(), childRepo: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => ExploreByCategoryController(dioClient: sl(), homeRepo: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => DetailsController(dioClient: sl(), serviceRepo: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => CheckOutController(dioClient: sl(), cartRepo: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => RedeemGiftController(dioClient: sl(), recipientRepo: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => GiftController(dioClient: sl(), giftRepo: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => PartnerController(dioClient: sl(), partnerRepo: sl()),fenix: true);
  Get.lazyPut(() => SearchProductController(dioClient: sl(), homeRepo: sl(), sharedPreferencesClass: sl()),fenix: true);





  /// External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => LoggingInterceptor());
  sl.registerLazySingleton(() => SharedPreferencesClass());


}