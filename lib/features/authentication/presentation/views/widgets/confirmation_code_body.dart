import 'dart:async';

import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_app_bar.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/features/authentication/presentation/view_models/code_verification_cubit/code_verification_cubit.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/icon_avatar.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/otp_form.dart';
import 'package:cogninue/features/parent/layout/presentation/views/layout_view.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../create_account_steps_view.dart';

class ConfirmationCodeBody extends StatefulWidget {
  const ConfirmationCodeBody({super.key});

  @override
  ConfirmationCodeBodyState createState() => ConfirmationCodeBodyState();
}

class ConfirmationCodeBodyState extends State<ConfirmationCodeBody> {
  final int otpLength = 6;
  bool isOtpFilled = false;
  bool? activateResendCode;
  late List<TextEditingController> _controllers;
  Timer? _resendCodeTimer;
  @override
  void initState() {
    super.initState();
    setTimerToActivateResendCode();
    _controllers = [];
  }

  void setTimerToActivateResendCode() {
    setState(() {
      activateResendCode = false;
    });
    _resendCodeTimer?.cancel();
    _resendCodeTimer = Timer(Duration(seconds: 60), () {
      if (mounted) {
        setState(() {
          activateResendCode = true;
        });
      }
    });
  }

  void _checkOtpFields(List<TextEditingController> controllers) {
    setState(() {
      isOtpFilled =
          controllers.every((controller) => controller.text.isNotEmpty);
    });
  }

  String setOtpCodeFromFields(List<TextEditingController> controllers) {
    String code = "";
    for (var controller in controllers) {
      code += controller.text;
    }

    return code;
  }

  @override
  void dispose() {
    _resendCodeTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(),
        Gap(24.h),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              Row(
                children: [
                  IconAvatar(
                    child: Assets.images.shieldShapeFill.svg(),
                  ),
                ],
              ),
              Gap(16.h),
              Text(
                'confirmation_code'.tr,
                style: AppTextStyles.kBlack28FontW600,
              ),
              Text(
                "verification_code_sent".tr,
                style: AppTextStyles.kTextTeretiary16FontW400,
              ),
              Gap(24.h),
              OtpForm(
                onGenerateFields: (controllers, focusNodes) {
                  _controllers = controllers;
                  for (var controller in controllers) {
                    controller.addListener(() => _checkOtpFields(controllers));
                  }
                },
              ),
              Gap(16.h),
              BlocConsumer<CodeVerificationCubit, CodeVerificationState>(
                listener: (context, state) {
                  if (state is ResendCodeSuccess) {
                    Get.snackbar("", state.message);
                  } else if (state is ResendCodeFailure) {
                    Get.snackbar("", state.message);
                  }
                },
                builder: (context, state) {
                  return Center(
                    child: TextButton(
                      style: ButtonStyle(
                        overlayColor:
                            WidgetStatePropertyAll(Colors.transparent),
                      ),
                      onPressed: () {
                        if (activateResendCode == true &&
                            state is ResendCodeLoading == false) {
                          setTimerToActivateResendCode();
                          BlocProvider.of<CodeVerificationCubit>(context)
                              .resendCode();
                        }
                      },
                      child: state is ResendCodeLoading
                          ? CircularProgressIndicator(color: ColorName.primary)
                          : Text(
                              '${"resend_code".tr} !!',
                              style:
                                  AppTextStyles.kNeutrual6016FontW500.copyWith(
                                color: activateResendCode!
                                    ? ColorName.primary
                                    : ColorName.neutral60,
                                fontFamily: AppTextStyles.getFontFamily(),
                              ),
                            ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.all(16.w),
          child: BlocConsumer<CodeVerificationCubit, CodeVerificationState>(
            listener: (context, state) {
              if (state is CodeVerificationSuccess) {
                if (state.parent.completedProfile == false) {
                  Get.offAllNamed(CreateAccountStepsView.id);
                } else {
                  Get.offAllNamed(LayoutView.id);
                }
              } else if (state is CodeVerificationFailure) {
                Get.snackbar("error".tr, state.errorMessage);
              }
            },
            builder: (context, state) {
              return CustomButton(
                enabeled: isOtpFilled,
                borderRadius: 21.r,
                isLoading: state is CodeVerificationLoading,
                title: "continue".tr,
                onTap: () {
                  if (isOtpFilled &&
                      state is CodeVerificationLoading == false) {
                    BlocProvider.of<CodeVerificationCubit>(context).verifyCode(
                      setOtpCodeFromFields(_controllers),
                    );
                  }
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
