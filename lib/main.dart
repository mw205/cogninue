import 'package:cogninue/core/routes/app_routes.dart';
import 'package:cogninue/core/utils/app_utils.dart';
import 'package:cogninue/core/utils/constants/constants.dart';
import 'package:cogninue/core/utils/simple_observer.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:cogninue/gen/fonts.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

void main() {
  Bloc.observer = SimpleObserver();
  runApp(const CogninueApp());
}

class CogninueApp extends StatelessWidget {
  const CogninueApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppScreenUtils.initUtils(context);
    return ScreenUtilInit(
      minTextAdapt: true,
      designSize: Size(393, 852),
      child: GetMaterialApp(
        defaultTransition: kTransition,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.light(
            primary: ColorName.primary,
          ),
          fontFamily: FontFamily.sFProRounded,
          scaffoldBackgroundColor: ColorName.white,
          appBarTheme: AppBarTheme(
            backgroundColor: ColorName.white,
            elevation: 0.0,
            scrolledUnderElevation: 0.0,
          ),
        ),
        getPages: AppRoutes.routes,
      ),
    );
  }
}
