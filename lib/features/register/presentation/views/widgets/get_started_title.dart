import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GetStartedTitle extends StatelessWidget {
  const GetStartedTitle({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      child: Text(
        "Stay closer to your child, starting here.",
        style: AppTextStyles.kBlack32FontW700,
      ),
    );
  }
}
