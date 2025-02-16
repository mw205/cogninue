import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/utils/helpers/helpers.dart';
import 'package:cogninue/features/home/presentation/views/widgets/add_child_card.dart';
import 'package:cogninue/features/home/presentation/views/widgets/children_section.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: EdgeInsets.only(top: 12.h),
          sliver: SliverAppBar(
            title: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "${"hi".tr} ,",
                    style: AppTextStyles.kBlack32FontW600,
                  ),
                  TextSpan(
                    text: "John Doe",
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
                      image: Assets.images.person.provider(),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SliverToBoxAdapter(child: AddChildCard()),
        SliverFillViewport(
          delegate: SliverChildListDelegate(
            [
              ChildrenSection(),
            ],
          ),
        )
      ],
    );
  }
}
