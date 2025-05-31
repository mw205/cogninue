import 'package:cached_network_image/cached_network_image.dart';
import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/utils/helpers/helpers.dart';
import 'package:cogninue/features/child/presentation/views/child_details_view.dart';
import 'package:cogninue/features/home/data/models/child_entity.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ChildCard extends StatelessWidget {
  const ChildCard({
    super.key,
    required this.child,
  });
  final ChildEntity child;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(
          ChildDetailsView.id,
          arguments: {
            'child': child,
          },
        );
      },
      child: Container(
        margin: EdgeInsets.only(left: 16.w, top: 16.h, right: 16.w),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: ColorName.surfaceContainerSecondary,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Hero(
              tag: child.image!,
              child: Container(
                width: double.infinity,
                height: 180.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
                  child: CachedNetworkImage(
                    imageUrl: child.image!,
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        const Center(child: CircularProgressIndicator()),
                    errorWidget: (context, url, error) =>
                        const Center(child: Icon(Icons.error)),
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  child.name!,
                  style: AppTextStyles.kBlack24FontW600.copyWith(
                    fontFamily: Helpers.textIsArabic(text: child.name!)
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
            Gap(9.h),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Row(
            //       children: [
            //         Text(
            //           "current_status".tr,
            //           style: AppTextStyles.kTextTeretiary16FontW500,
            //         ),
            //         Gap(23.w),
            //         Text(
            //           "child.status",
            //           style: AppTextStyles.kBlack16FontW600,
            //         ),
            //       ],
            //     ),
            //     Row(
            //       children: [
            //         Text(
            //           'mood'.tr,
            //           style: AppTextStyles.kTextTeretiary16FontW500,
            //         ),
            //         Gap(23.w),
            //         Text(
            //           "child.mood",
            //           style: AppTextStyles.kBlack16FontW600,
            //         ),
            //       ],
            //     ),
            //   ],
            // ),
            // Gap(20.h),
            // SizedBox(
            //   width: double.infinity,
            //   height: 60.h,
            //   child: CustomLineChart(
            //     data: [1, 2, 3, 2, 3, 1, 2, 3],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
