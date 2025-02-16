import 'package:cogninue/core/utils/app_utils.dart';
import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_back_button.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/features/authentication/presentation/view_models/get_started_cubit/get_started_cubit.dart';
import 'package:cogninue/features/authentication/presentation/views/create_an_account_view.dart';
import 'package:cogninue/features/authentication/presentation/views/log_in_view.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class RegisterAsParentCard extends StatelessWidget {
  const RegisterAsParentCard({super.key});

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
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Gap(24.h),
              Row(
                children: [
                  CustomBackButton(
                    onPressed: () {
                      BlocProvider.of<GetStartedCubit>(context).choiceRemoved();
                    },
                  ),
                ],
              ),
              Gap(16.h),
              Text(
                "parent_role".tr,
                style: AppTextStyles.kBlack24FontW600.copyWith(
                  fontFamily: AppTextStyles.getFontFamily(),
                ),
              ),
              Gap(4.h),
              Text(
                "parent_description".tr,
                style: AppTextStyles.kTextTeretiary16FontW500,
              ),
              Gap(16.h),
              CustomButton(
                titleTextStyle: AppTextStyles.kWhite15FontW700.copyWith(
                  fontFamily: AppTextStyles.getFontFamily(),
                ),
                borderRadius: 21.r,
                title: "create_an_account".tr,
                onTap: () {
                  Get.toNamed(CreateAnAccountView.id);
                },
              ),
              Gap(16.h),
              CustomButton(
                  borderRadius: 21.r,
                  title: "login".tr,
                  titleTextStyle: AppTextStyles.kBlack15FontW700,
                  color: ColorName.containerQuanternary,
                  onTap: () {
                    Get.toNamed(LogInView.id);
                  }),
              Gap(16.h),
              CustomButton(
                height: 56.h,
                borderRadius: 21.r,
                titleTextStyle: AppTextStyles.kBlack15FontW700,
                color: ColorName.containerQuanternary,
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Assets.images.googleFill.svg(),
                    Gap(8.w),
                    Text(
                      "continue_with_google".tr,
                      style: AppTextStyles.kBlack15FontW700,
                    ),
                  ],
                ),
              ),
              Gap(24.h)
            ],
          ),
        ),
      ),
    );
  }
}
