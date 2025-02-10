import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_app_bar.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/authentication/presentation/view_models/login_cubit/login_cubit.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/icon_avatar.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class LogInBody extends StatefulWidget {
  const LogInBody({super.key});

  @override
  State<LogInBody> createState() => _LogInBodyState();
}

class _LogInBodyState extends State<LogInBody> {
  bool isButtonEnabled = false;
  late LoginCubit loginCubit;
  @override
  void initState() {
    super.initState();
    loginCubit = BlocProvider.of<LoginCubit>(context);
    doesUserEnterNames();
  }

  void doesUserEnterNames() {
    loginCubit.emailController.addListener(updateButtonState);
    loginCubit.passwordController.addListener(updateButtonState);
  }

  void updateButtonState() {
    setState(() {
      isButtonEnabled = loginCubit.emailController.text.isNotEmpty &&
          loginCubit.passwordController.text.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(),
        Gap(24.h),
        Row(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: IconAvatar(
                child: Assets.images.userFollow.svg(),
              ),
            ),
          ],
        ),
        Gap(
          16.h,
        ),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              Text(
                'join_as_parent'.tr,
                style: AppTextStyles.kBlack28FontW600,
              ),
              Text(
                'parent_description'.tr,
                style: AppTextStyles.kTextTeretiary16FontW400,
              ),
              Gap(
                24.h,
              ),
              CustomTextFormField(
                label: 'email'.tr,
                textEditingController: loginCubit.emailController,
              ),
              Gap(16.h),
              CustomTextFormField(
                label: 'password'.tr,
                obscureText: true,
                textEditingController: loginCubit.passwordController,
              ),
              Gap(16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      'forgot_password'.tr,
                      style: AppTextStyles.kPrimary14FontW500
                          .copyWith(fontSize: 16.sp),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.all(16.w),
          child: CustomButton(
            enabeled: isButtonEnabled,
            title: "sign_in".tr,
            onTap: () {},
            borderRadius: 21.r,
          ),
        )
      ],
    );
  }
}
