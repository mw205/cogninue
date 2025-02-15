import 'package:cogninue/features/authentication/presentation/views/get_started_view.dart';
import 'package:cogninue/features/authentication/presentation/views/select_language_view.dart';
import 'package:cogninue/features/splash/presentation/views/widgets/splash_view_body.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
      () {
        Get.offNamed(SelectLanguageView.id);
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
