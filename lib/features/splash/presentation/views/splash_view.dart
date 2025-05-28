import 'package:cogninue/core/cubits/auth_cubit/auth_cubit.dart';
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
    _checkAuthAndNavigate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorName.primary.withValues(alpha: 0.8),
      body: SplashViewBody(),
    );
  }

  Future<void> _checkAuthAndNavigate() async {
    if (!mounted) return;
    final loginCubit = BlocProvider.of<AuthCubit>(context);

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    final bool localeSet = UserSettings.userAlreadySetLocale();
    final bool isAuthenticated = await loginCubit.isUserAuthenticated();
    final bool isVerified = await loginCubit.isUserVerified();

    if (!mounted) return;

    if (!localeSet) {
      Get.offNamed(SelectLanguageView.id);
    } else if (!isAuthenticated) {
      Get.offNamed(GetStartedView.id);
    } else {
      if (isVerified) {
        Get.offNamed(LayoutView.id);
      } else {
        Get.offNamed(GetStartedView.id);
      }
    }
  }
}
