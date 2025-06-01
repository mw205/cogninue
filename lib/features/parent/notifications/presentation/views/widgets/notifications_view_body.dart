import 'package:cogninue/features/parent/notifications/presentation/views/widgets/notification_app_bar.dart';
import 'package:cogninue/features/parent/notifications/presentation/views/widgets/notifications_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class NotificationsViewBody extends StatelessWidget {
  const NotificationsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: 51.h),
          child: NotificationAppBar(),
        ),
        Gap(24.h),
        Expanded(
          child: NotificationsTabs(),
        ),
      ],
    );
  }
}
