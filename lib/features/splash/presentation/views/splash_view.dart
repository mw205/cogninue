import 'package:cogninue/features/authentication/presentation/view_models/login_cubit/login_cubit.dart';
import 'package:cogninue/features/language/presentation/views/select_language_view.dart';
import 'package:cogninue/features/layout/presentation/views/layout_view.dart';
import 'package:cogninue/features/splash/presentation/views/widgets/splash_view_body.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../../core/utils/user_settings.dart';
import '../../../authentication/presentation/views/get_started_view.dart';

class SplashView extends StatefulWidget {
  static const id = '/';
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(
      const Duration(seconds: 2),
      () async {
        bool isUserAuthenticated =
            await BlocProvider.of<LoginCubit>(context).isUserAuthenticated();

        if (UserSettings.userAlreadySetLocale() == false) {
          Get.offNamed(SelectLanguageView.id);
        } else if (isUserAuthenticated) {
          Get.offNamed(LayoutView.id);
        } else if (UserSettings.userAlreadySetLocale() &&
            isUserAuthenticated == false) {
          Get.offNamed(GetStartedView.id);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorName.primary.withValues(alpha: 0.8),
      body: SplashViewBody(),
    );
  }
}
