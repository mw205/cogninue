import 'package:cogninue/core/cubits/auth_cubit/auth_cubit.dart';
import 'package:cogninue/features/language/presentation/views/select_language_view.dart';
import 'package:cogninue/features/parent/layout/presentation/views/layout_view.dart';
import 'package:cogninue/features/splash/presentation/views/widgets/splash_view_body.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../../core/data_sources/logged_in_child_local_data_source.dart';
import '../../../../core/di/di.dart';
import '../../../../core/utils/user_settings.dart';
import '../../../authentication/presentation/views/get_started_view.dart';
import '../../../child/home/presentation/views/child_home_view.dart';

class SplashView extends StatefulWidget {
  static const id = '/';
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  static const splashDelay = Duration(seconds: 2);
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

    await Future.delayed(splashDelay);

    if (!mounted) return;

    final bool localeSet = UserSettings.userAlreadySetLocale();
    final String? childToken = await _getChildToken();
    final bool isAuthenticated = await _isUserAuthenticated();
    final bool isVerified = await _isUserVerified();

    if (!mounted) return;

    _navigateBasedOnState(localeSet, childToken, isAuthenticated, isVerified);
  }

  Future<String?> _getChildToken() async {
    final loggedInChildLocalDataSource =
        serviceLocator.get<LoggedInChildLocalDataSource>();
    return await loggedInChildLocalDataSource.getToken();
  }

  Future<bool> _isUserAuthenticated() async {
    final loginCubit = BlocProvider.of<AuthCubit>(context);
    return await loginCubit.isUserAuthenticated();
  }

  Future<bool> _isUserVerified() async {
    final loginCubit = BlocProvider.of<AuthCubit>(context);
    return await loginCubit.isUserVerified();
  }

  void _navigateBasedOnState(
    bool localeSet,
    String? childToken,
    bool parentIsAuthenticated,
    bool parentIsVerified,
  ) {
    // go to language page to choose a language first.
    if (!localeSet) {
      Get.offNamed(SelectLanguageView.id);
    }
    // if the child is logged in, navigate to child home view.
    else if (childToken != null && childToken.isNotEmpty) {
      Get.offAll(() => ChildHomeView());
    }
    //--parent login--
    //if neither parent nor child is logged in,and if the parent is not verified navigate to get started view.
    else if (!parentIsAuthenticated ||
        !parentIsVerified ||
        childToken == null ||
        childToken.isEmpty) {
      Get.offNamed(GetStartedView.id);
    } else {
      Get.offNamed(parentIsVerified ? LayoutView.id : GetStartedView.id);
    }
  }
}
