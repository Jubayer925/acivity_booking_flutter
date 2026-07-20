
import 'package:fahader1/util/app_routes/app_routes.dart';
import 'package:fahader1/util/language/language.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'di_container.dart' as di;
import 'package:get_storage/get_storage.dart';
import 'package:get/get.dart';
import 'features/splash/view/screens/splash_screen.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );

  await GetStorage.init();
  final box = GetStorage();

  String savedLang = box.read('app_language') ?? 'en_US';

  await di.init();
  runApp(MyApp(savedLang));

}

class MyApp extends StatelessWidget {
  final String savedLanguage;

  const MyApp(this.savedLanguage, {super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          translations: LocalString(),
          locale: Locale(savedLanguage.split('_')[0], savedLanguage.split('_')[1]),
          fallbackLocale: const Locale('en', 'US'),
          debugShowCheckedModeBanner: false,
          title: 'My Closet AI',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),

           //home:TapPaymentPage(),
           initialRoute: SplashScreen.routeName,
           getPages: AppRoutes.appRoutes,

        );
      },
    );
  }
}