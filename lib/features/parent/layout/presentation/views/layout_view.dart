import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/features/home/presentation/views/home_view.dart';
import 'package:cogninue/features/parent/notifications/presentation/views/notifications_view.dart';
import 'package:cogninue/features/parent/profile/presentation/views/profile_view.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LayoutView extends StatefulWidget {
  static String id = "/layout";
  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: [HomeView(), NotificationsView(), ProfileView()],
      ),
      bottomNavigationBar: SizedBox(
        height: 75.h,
        child: BottomNavigationBar(
          onTap: (value) {
            setState(() {
              currentIndex = value;
            });
          },
          currentIndex: currentIndex,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          backgroundColor: ColorName.surfaceContainerSecondary,
          selectedLabelStyle: AppTextStyles.kPrimary12FontW500,
          unselectedLabelStyle: AppTextStyles.kTextTeretiary12FontW500,
          items: [
            BottomNavigationBarItem(
              icon: Assets.images.home.svg(width: 24.w),
              activeIcon: Assets.images.homeFill.svg(width: 24.w),
              label: "home".tr,
            ),
            BottomNavigationBarItem(
              icon: Assets.images.notificationLine.svg(width: 24.w),
              activeIcon: Assets.images.notificationFill.svg(width: 24.w),
              label: "notifications".tr,
            ),
            BottomNavigationBarItem(
              icon: Assets.images.groupLine.svg(width: 24.w),
              activeIcon: Assets.images.groupFill.svg(width: 24.w),
              label: "profile".tr,
            ),
          ],
        ),
      ),
    );
  }
}
