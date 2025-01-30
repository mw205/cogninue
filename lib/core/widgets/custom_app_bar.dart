import 'package:cogninue/core/widgets/language_button.dart';
import 'package:cogninue/core/widgets/logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 54.h,
        ),
        Row(
          children: [
            Logo(),
            Spacer(),
            LanguageButton(),
          ],
        ),
      ],
    );
  }
}
