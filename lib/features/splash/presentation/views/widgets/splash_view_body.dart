import 'package:cogninue/core/utils/app_utils.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

///This Widget will return the splash screen body
///it contains a stack of the logo and an image behind it

class SplashViewBody extends StatelessWidget {
  const SplashViewBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // this will make the image can cross the edges of the screen
        Positioned(
          top: AppScreenUtils.h * 0.05,
          left: -300,
          right: -200,
          bottom: -100,
          child: FittedBox(
            clipBehavior: Clip.none,
            child: Assets.images.splash.svg(),
          ),
        ),
        // animate the logo when the app starts
        Center(
          child: Assets.images.logo
              .svg()
              .animate()
              .fadeIn(duration: 800.milliseconds),
        ),
      ],
    );
  }
}
