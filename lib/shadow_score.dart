import 'core/routes/app_router.dart';
import 'core/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shadow_score/core/theming/color_manger.dart';

class ShadowScoreApp extends StatelessWidget {
  const ShadowScoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'ShadowScore',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            scaffoldBackgroundColor: ColorManager.black,
            primaryColor: ColorManager.orange,

            colorScheme: const ColorScheme.dark(
              primary: ColorManager.orange,
              secondary: ColorManager.purple,
              surface: ColorManager.darkBlack,
              background: ColorManager.black,
              error: ColorManager.red,
              onPrimary: ColorManager.black,
              onSecondary: ColorManager.white,
              onSurface: ColorManager.white,
              onBackground: ColorManager.white,
              onError: ColorManager.white,
            ),

            appBarTheme: const AppBarTheme(
              backgroundColor: ColorManager.black,
              foregroundColor: ColorManager.white,
              elevation: 0,
              systemOverlayStyle: SystemUiOverlayStyle(
                statusBarColor: Colors.transparent,
                statusBarIconBrightness: Brightness.light,
              ),
            ),

            cardColor: ColorManager.darkBlack,
            dividerColor: ColorManager.mediumGrey,

            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: ColorManager.darkGrey,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: ColorManager.mediumGrey),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: ColorManager.mediumGrey),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: ColorManager.orange),
              ),
            ),

            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              backgroundColor: ColorManager.black,
              selectedItemColor: ColorManager.orange,
              unselectedItemColor: ColorManager.grey,
              type: BottomNavigationBarType.fixed,
            ),
          ),
          initialRoute: Routes.splashScreen,
          onGenerateRoute: AppRouter().generateRoute,
        );
      },
    );
  }
}
