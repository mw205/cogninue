import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        onTap: () {},
        child: Container(
          height: 32.h,
          width: 69.w,
          decoration: BoxDecoration(
            color: ColorName.containerQuanternary,
            borderRadius: BorderRadius.circular(100.r),
          ),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Assets.images.earthIcon.svg(),
              ),
              Text(
                'AR',
                style: AppTextStyles.kBlack16FontW500,
              )
            ],
          ),
        ),
      ),
    );
  }
}
