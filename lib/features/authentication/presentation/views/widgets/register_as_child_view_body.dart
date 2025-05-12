import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_app_bar.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/authentication/presentation/views/scanner_view.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/header_with_description.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class RegisterAsChildViewBody extends StatefulWidget {
  const RegisterAsChildViewBody({super.key});

  @override
  State<RegisterAsChildViewBody> createState() =>
      _RegisterAsChildViewBodyState();
}

class _RegisterAsChildViewBodyState extends State<RegisterAsChildViewBody> {
  late TextEditingController childIdController;
  late TextEditingController passwordController;
  @override
  void initState() {
    super.initState();
    childIdController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(),
        Gap(28.h),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              HeaderWithDescription(
                icon: Assets.images.userFollow.svg(),
                title: "join_as_child".tr,
                description: "child_description".tr,
              ),
              Gap(28.h),
              CustomTextFormField(
                label: "child_id".tr,
                textEditingController: childIdController,
              ),
              CustomTextFormField(
                label: "password".tr,
                obscureText: true,
                textEditingController: passwordController,
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.all(16.h),
          child: CustomButton(
            borderRadius: 21.r,
            onTap: () {},
            title: "login".tr,
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            right: 16.h,
            left: 16.h,
            bottom: 16.h,
          ),
          child: CustomButton(
            borderRadius: 21.r,
            color: ColorName.surfaceContainerQuanternary,
            onTap: () {
              Get.toNamed(ScannerView.id);
            },
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 18.5.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Assets.images.qrScanner.svg(),
                  Gap(8.w),
                  Text(
                    "scan_qr_code".tr,
                    style: AppTextStyles.kBlack16FontW600,
                  ),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}
