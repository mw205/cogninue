import 'package:cogninue/core/cubits/auth_cubit/auth_cubit.dart';
import 'package:cogninue/core/cubits/localization_cubit/localization_cubit.dart';
import 'package:cogninue/core/di/di.dart';
import 'package:cogninue/core/localization/app_localization.dart';
import 'package:cogninue/core/routes/app_routes.dart';
import 'package:cogninue/core/utils/app_utils.dart';
import 'package:cogninue/core/utils/constants/constants.dart';
import 'package:cogninue/features/authentication/data/repos/auth_repository.dart';
import 'package:cogninue/features/authentication/presentation/views/create_account_steps_view.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CogninueApp extends StatelessWidget {
  const CogninueApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppScreenUtils.initUtils(context);
    return ScreenUtilInit(
      minTextAdapt: true,
      designSize: Size(393, 852),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => LocalizationCubit()..onInit(),
          ),
          BlocProvider(
            create: (context) => AuthCubit(
              serviceLocator.get<AuthRepository>(),
            ),
          ),
        ],
        child: Builder(
          builder: (context) {
            return GetMaterialApp(
              initialRoute: CreateAccountStepsView.id,
              translations: AppLocalization(),
              locale: BlocProvider.of<LocalizationCubit>(context)
                  .currentLocaleOption
                  ?.locale,
              fallbackLocale: Locale("en"),
              defaultTransition: kTransition,
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                colorScheme: ColorScheme.light(
                  primary: ColorName.primary,
                ),
                scaffoldBackgroundColor: ColorName.white,
                appBarTheme: AppBarTheme(
                  backgroundColor: ColorName.white,
                  elevation: 0.0,
                  scrolledUnderElevation: 0.0,
                ),
              ),
              getPages: AppRoutes.routes,
            );
          },
        ),
      ),
    );
  }
}
