import 'package:cogninue/core/utils/app_utils.dart';
import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_app_bar.dart';
import 'package:cogninue/features/child/presentation/views/widgets/child_info_section.dart';
import 'package:cogninue/features/child/presentation/views/widgets/custom_menu_button.dart';
import 'package:cogninue/features/home/data/models/child.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'widgets/donut_chart.dart';

class ChildDetailsView extends StatelessWidget {
  const ChildDetailsView({super.key, required this.child});
  static String id = "/child_details";
  final Child child;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DefaultTabController(
        length: 2,
        child: CustomScrollView(
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: Stack(
                children: [
                  Hero(
                    transitionOnUserGestures: true,
                    tag: child.imageUrl,
                    child: Container(
                      height: 400.h,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage(child.imageUrl),
                        ),
                      ),
                    ),
                  ),
                  CustomAppBar(
                    actions: [
                      CustomMenuButton(),
                    ],
                  ),
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: ChildInfoSection(child: child),
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(
                horizontal: 18.w,
                vertical: 8.h,
              ),
              sliver: SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 165.w,
                      height: 165.w,
                      child: DonutChart(
                        filledValue: 74,
                        showTitle: true,
                      ),
                    ),
                    Column(
                      spacing: 8.h,
                      children: [
                        StatisticsTile(
                          label: "last_use".tr,
                          amount: "2h,ago",
                        ),
                        StatisticsTile(
                          label: "duration_of_use".tr,
                          amount: "7h",
                        ),
                        StatisticsTile(
                          label: "levels_passed".tr,
                          amount: "2",
                        ),
                        StatisticsTile(
                          label: "levels_failed".tr,
                          amount: "3",
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class StatisticsTile extends StatelessWidget {
  const StatisticsTile({super.key, required this.label, required this.amount});
  final String label;
  final String amount;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppScreenUtils.w * 0.4,
      padding: EdgeInsetsDirectional.only(
        start: 4.w,
        end: 12.w,
        top: 16.h,
        bottom: 16.h,
      ),
      decoration: BoxDecoration(
        color: ColorName.mintCream,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.kDarkGrey14FontW500,
          ),
          Text(
            amount,
            style: AppTextStyles.kDarkGrey14FontW500,
          )
        ],
      ),
    );
  }
}
