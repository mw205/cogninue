import 'package:cogninue/core/widgets/custom_back_button.dart';
import 'package:cogninue/core/widgets/language_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class CustomAppBarWithLanguageButton extends StatelessWidget {
  const CustomAppBarWithLanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(52.h),
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomBackButton(),
            ),
            Spacer(),
            LanguageButton(),
          ],
        ),
      ],
    );
  }
}
