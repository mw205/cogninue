import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/gen/fonts.gen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class GetStartedTitle extends StatelessWidget {
  const GetStartedTitle({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      child: Text(
        "stay_closer".tr,
        style: AppTextStyles.kBlack32FontW700.copyWith(
          fontFamily: FontFamily.rubik,
        ),
      ),
    );
  }
}
