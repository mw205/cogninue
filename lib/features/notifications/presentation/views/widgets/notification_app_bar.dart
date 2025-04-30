import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class NotificationAppBar extends StatelessWidget {
  const NotificationAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "",
        ),
        Text('notifications'.tr, style: AppTextStyles.kBlack20FontW600),
        IconButton(
          icon: Icon(Icons.settings, size: 31.sp, color: Colors.orange),
          onPressed: () {},
        ),
      ],
    );
  }
}
