import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_app_bar.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/authentication/data/models/login_as_child_request_body.dart';
import 'package:cogninue/features/authentication/presentation/view_models/register_as_child_cubit/register_as_child_cubit.dart';
import 'package:cogninue/features/authentication/presentation/views/scanner_view.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/header_with_description.dart';
import 'package:cogninue/features/child/home/presentation/views/child_home_view.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
  late TextEditingController usernameController;
  late TextEditingController passwordController;
  @override
  void initState() {
    super.initState();
    usernameController = TextEditingController();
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
                label: "user_name".tr,
                textEditingController: usernameController,
              ),
              Gap(8.h),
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
          child: BlocConsumer<RegisterAsChildCubit, RegisterAsChildState>(
            listener: (context, state) {
              if (state is RegisterAsChildSuccess) {
                Get.offAllNamed(ChildHomeView.id);
              } else if (state is RegisterAsChildFailure) {
                Get.snackbar("error".tr, state.errorMessage);
              }
            },
            builder: (context, state) {
              return CustomButton(
                borderRadius: 21.r,
                isLoading: state is RegisterAsChildLoading,
                onTap: () {
                  if (state is RegisterAsChildLoading == false) {
                    var requestBody = LoginAsChildRequestBody(
                      username: usernameController.text,
                      password: passwordController.text,
                    );
                    BlocProvider.of<RegisterAsChildCubit>(context)
                        .registerAsChild(requestBody);
                  }
                },
                title: "login".tr,
              );
            },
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
