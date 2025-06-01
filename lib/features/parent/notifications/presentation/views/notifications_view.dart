import 'package:cogninue/features/parent/notifications/presentation/views/widgets/notifications_view_body.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});
  static const String id = "/notifications";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            bottom: 425.h,
            child: Assets.images.notificationBg1.svg(fit: BoxFit.cover),
          ),
          Positioned(
            top: -210.h,
            left: 200.w,
            right: 0.w,
            bottom: 400.h,
            child: Assets.images.notificationBg2.svg(),
          ),
          NotificationsViewBody(),
        ],
      ),
    );
  }
}
