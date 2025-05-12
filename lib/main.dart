import 'package:cogninue/core/cubits/localization_cubit/localization_cubit.dart';
import 'package:cogninue/core/di/di.dart';
import 'package:cogninue/core/localization/app_localization.dart';
import 'package:cogninue/core/routes/app_routes.dart';
import 'package:cogninue/core/utils/app_utils.dart';
import 'package:cogninue/core/utils/constants/constants.dart';
import 'package:cogninue/core/utils/helpers/local_storage_helper.dart';
import 'package:cogninue/core/utils/simple_observer.dart';
import 'package:cogninue/features/authentication/presentation/view_models/login_cubit/login_cubit.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'features/authentication/data/repos/login_repository_impl.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorageHelper.initLocalStorage();
  initServiceLocators();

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
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => LocalizationCubit()..onInit(),
          ),
          BlocProvider(
            create: (context) => LoginCubit(
              serviceLocator.get<LoginRepositoryImpl>(),
            ),
          ),
        ],
        child: Builder(
          builder: (context) {
            return GetMaterialApp(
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
