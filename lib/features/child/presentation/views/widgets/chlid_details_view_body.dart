import 'package:cogninue/core/widgets/custom_app_bar.dart';
import 'package:cogninue/features/child/presentation/views/widgets/child_info_section.dart';
import 'package:cogninue/features/child/presentation/views/widgets/custom_menu_button.dart';
import 'package:cogninue/features/child/presentation/views/widgets/donut_chart.dart';
import 'package:cogninue/features/child/presentation/views/widgets/statistics_tile.dart';
import 'package:cogninue/features/home/data/models/child.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ChlidDetailsViewBody extends StatelessWidget {
  const ChlidDetailsViewBody({
    super.key,
    required this.child,
  });

  final Child child;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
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
    );
  }
}
