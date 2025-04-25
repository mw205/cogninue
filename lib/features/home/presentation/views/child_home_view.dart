import 'package:cached_network_image/cached_network_image.dart';
import 'package:cogninue/features/child/presentation/views/widgets/donut_chart.dart';
import 'package:cogninue/features/home/data/models/child_info.dart';
import 'package:cogninue/features/home/presentation/views/widgets/child_info_list_tile.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../core/utils/constants/app_text_styles.dart';
import '../../../../core/utils/helpers/helpers.dart';

class ChildHomeView extends StatelessWidget {
  const ChildHomeView({super.key});
  static String id = "/child_home_view";
  @override
  Widget build(BuildContext context) {
    ChildInfo info = ChildInfo(
      image:
          "https://media.istockphoto.com/id/1399611777/photo/portrait-of-a-smiling-little-brown-haired-boy-looking-at-the-camera-happy-kid-with-good.jpg?s=612x612&w=0&k=20&c=qZ63xODwrnc81wKK0dwc3tOEf2lghkQQKmotbF11q7Q=",
      name: "Ali",
      device: "Iphone 11",
      connectionState: ChildConnectionState.disconnected,
    );
    return Scaffold(
      appBar: AppBar(
        title: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "${"hi".tr} ,",
                style: AppTextStyles.kBlack32FontW600,
              ),
              TextSpan(
                text: info.name,
                style: AppTextStyles.kBlack32FontW600.copyWith(
                  fontFamily: Helpers.textIsArabic(text: "John Doe")
                      ? AppTextStyles.arabicFontFamily
                      : AppTextStyles.englishFontFamily,
                ),
              ),
            ],
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Container(
              height: 48.h,
              width: 48.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: CachedNetworkImageProvider(info.image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Gap(32.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("69%", style: AppTextStyles.kPrimary64FontW500),
                SizedBox(
                    height: 60.h,
                    width: 60.h,
                    child: DonutChart(filledValue: 69, showTitle: false))
              ],
            ),
            Gap(27.h),
            Flexible(
              child: ListView(
                children: [
                  ChildInfoListTile(
                    title: "name".tr,
                    value: info.name,
                  ),
                  Gap(18.h),
                  ChildInfoListTile(
                    title: "status".tr,
                    value: info.connectionState.name,
                    valueColor: ColorName.error,
                  ),
                  Gap(18.h),
                  ChildInfoListTile(
                    title: "phone".tr,
                    value: info.device,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
