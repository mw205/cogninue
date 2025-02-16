import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/utils/helpers/helpers.dart';
import 'package:cogninue/core/widgets/custom_app_bar.dart';
import 'package:cogninue/features/home/data/models/child.dart';
import 'package:cogninue/features/home/presentation/views/widgets/custom_line_chart.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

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
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Container(
                          width: 32.w,
                          height: 32.w,
                          decoration: BoxDecoration(
                            color: ColorName.surfaceContainerQuanternary,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: IconButton(
                              onPressed: () {
                                //open dialog
                              },
                              icon: Icon(
                                Icons.more_vert_outlined,
                                color: ColorName.textSecondary,
                                size: 20.sp,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: ChildInfoSection(child: child),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                child: Container(
                  decoration: BoxDecoration(
                    color: ColorName.neutral95,
                    borderRadius: BorderRadius.circular(9.r),
                  ),
                  child: TabBar(
                    automaticIndicatorColorAdjustment: true,
                    labelColor: Colors.black,
                    physics: BouncingScrollPhysics(),
                    indicatorSize: TabBarIndicatorSize.tab,
                    overlayColor: WidgetStatePropertyAll(Colors.transparent),
                    dividerColor: Colors.transparent,
                    indicatorPadding: EdgeInsets.all(2.w),
                    labelStyle: AppTextStyles.kBlack13FontW400,
                    indicator: BoxDecoration(
                      color: ColorName.white,
                      borderRadius: BorderRadius.circular(7.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withValues(alpha: 0.5),
                        )
                      ],
                    ),
                    tabs: [
                      Tab(
                        text: "mood".tr,
                        height: 24.h,
                      ),
                      Tab(
                        text: "progress".tr,
                        height: 24.h,
                      )
                    ],
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 8.h),
              sliver: SliverToBoxAdapter(
                child: SizedBox(
                  height: 60.h,
                  child: TabBarView(
                    physics: BouncingScrollPhysics(),
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.h),
                        child: SizedBox(
                          height: 60.h,
                          child: CustomLineChart(
                            data: child.moodHistory,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.h),
                        child: SizedBox(
                          height: 60.h,
                          child: CustomLineChart(
                            data: child.moodHistory,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ChildInfoSection extends StatelessWidget {
  const ChildInfoSection({super.key, required this.child});
  final Child child;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(
            right: 16.w,
            left: 16.w,
            top: 12.h,
            bottom: 16.h,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                child.name,
                style: AppTextStyles.kBlack24FontW600.copyWith(
                  fontFamily: Helpers.textIsArabic(text: child.name)
                      ? AppTextStyles.arabicFontFamily
                      : AppTextStyles.englishFontFamily,
                ),
              ),
              Text(
                "${child.age} ${"years".tr}",
                style: AppTextStyles.kTextTeretiary16FontW500,
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            right: 16.w,
            left: 16.w,
            top: 12.h,
            bottom: 16.h,
          ),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              "child_bio".tr,
              style: AppTextStyles.kTextSecondary16FontW500,
            ),
          ),
        ),
      ],
    );
  }
}
