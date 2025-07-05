import 'package:cached_network_image/cached_network_image.dart';
import 'package:cogninue/core/models/child_model.dart';
import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/utils/helpers/helpers.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/features/parent/children/presentation/views/widgets/donut_chart.dart';
import 'package:cogninue/features/child/home/presentation/widgets/child_info_list_tile.dart';
import 'package:cogninue/features/levels/presentation/views/parent_levels_view.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ChildHomeViewBody extends StatefulWidget {
  const ChildHomeViewBody({super.key, required this.child});

  final ChildModel child;

  @override
  State<ChildHomeViewBody> createState() => _ChildHomeViewBodyState();
}

class _ChildHomeViewBodyState extends State<ChildHomeViewBody> {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverAppBar(
          pinned: true,
          floating: false,
          expandedHeight: 80.h,
          flexibleSpace: FlexibleSpaceBar(
            titlePadding: EdgeInsetsDirectional.only(start: 16.w, bottom: 16.h),
            title: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "${"hi".tr}, ",
                    style: AppTextStyles.kBlack28FontW600,
                  ),
                  TextSpan(
                    text: widget.child.name!.split(" ").first,
                    style: AppTextStyles.kBlack28FontW600.copyWith(
                      fontFamily: Helpers.textIsArabic(text: widget.child.name!)
                          ? AppTextStyles.arabicFontFamily
                          : AppTextStyles.englishFontFamily,
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Container(
                height: 48.h,
                width: 48.h,
                decoration: const BoxDecoration(shape: BoxShape.circle),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24.h),
                  child: CachedNetworkImage(
                    imageUrl: widget.child.image ?? '',
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        const Center(child: CircularProgressIndicator()),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                  ),
                ),
              ),
            ),
          ],
        ),

        SliverGap(32.h),

        /// Donut Chart & %
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("0%", style: AppTextStyles.kPrimary64FontW500),
                SizedBox(
                  height: 60.h,
                  width: 60.h,
                  child: DonutChart(filledValue: 0.5, showTitle: false),
                ),
              ],
            ),
          ),
        ),

        /// Info Tiles
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          sliver: SliverList(
            delegate: SliverChildListDelegate(
              [
                Gap(24.h),
                ChildInfoListTile(
                  title: "name".tr,
                  value: widget.child.name ?? 'N/A',
                ),
                Gap(18.h),
                ChildInfoListTile(
                  title: "status".tr,
                  value: "N/A",
                  valueColor: ColorName.error,
                ),
                Gap(18.h),
                ChildInfoListTile(
                  title: "phone".tr,
                  value: "N/A",
                ),
              ],
            ),
          ),
        ),

        /// Let's Play Button
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
            child: SizedBox(
              width: double.infinity,
              height: 56.h,
              child: CustomButton(
                onTap: () {
                  Get.toNamed(ParentsLevelsInfoView.id);
                },
                title: "Let's play",
              ),
            ),
          ),
        ),
      ],
    );
  }
}
