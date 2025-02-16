import 'package:cogninue/core/utils/app_utils.dart';
import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/features/authentication/presentation/view_models/get_started_cubit/get_started_cubit.dart';
import 'package:cogninue/features/authentication/presentation/views/register_as_child_view.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/get_started_choice.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class GetStartedCard extends StatefulWidget {
  const GetStartedCard({super.key});

  @override
  State<GetStartedCard> createState() => _GetStartedCardState();
}

class _GetStartedCardState extends State<GetStartedCard> {
  bool isParent = false;
  bool isChild = false;
  bool userMakeAChoice = false;
  void choosingRole({required bool parent, required bool child}) {
    setState(() {
      userMakeAChoice = true;
      if (parent) {
        isParent = true;
        isChild = false;
      } else {
        isChild = true;
        isParent = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(12.h),
      child: Container(
        decoration: BoxDecoration(
          color: ColorName.containerSecondary,
          borderRadius: BorderRadius.circular(32.r),
        ),
        width: AppScreenUtils.w,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Gap(24.h),
              Text(
                "${"get_started".tr} !!",
                style: AppTextStyles.kBlack24FontW600.copyWith(
                  fontFamily: AppTextStyles.getFontFamily(),
                ),
              ),
              Text(
                "${"choose_role".tr}!",
                style: AppTextStyles.kBlack16FontW500,
              ),
              Gap(16.h),
              RoleOption(
                isEnabled: isParent,
                onTap: () {
                  choosingRole(child: false, parent: true);
                },
                title: "parent_role".tr,
                subtitle: "parent_description".tr,
                image: Assets.images.userFollow.svg(),
              ),
              Gap(12.h),
              RoleOption(
                isEnabled: isChild,
                onTap: () {
                  choosingRole(child: true, parent: false);
                },
                title: "child_role".tr,
                subtitle: "child_description".tr,
                image: Assets.images.userHeart.svg(),
              ),
              Gap(12.h),
              Padding(
                padding: EdgeInsets.only(
                  bottom: 24.h,
                  top: 16.h,
                ),
                child: CustomButton(
                  enabeled: userMakeAChoice,
                  borderRadius: 21.r,
                  title: "get_started".tr,
                  onTap: () {
                    if (isParent) {
                      BlocProvider.of<GetStartedCubit>(context).parentChosen();
                    } else if (isChild) {
                      Get.toNamed(RegisterAsChildView.id);
                    }
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
