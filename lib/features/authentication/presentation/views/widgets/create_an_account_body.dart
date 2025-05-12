import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_app_bar.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/authentication/data/models/login_as_parent_request_body.dart';
import 'package:cogninue/features/authentication/presentation/view_models/create_an_account_cubit/create_an_account_cubit.dart';
import 'package:cogninue/features/authentication/presentation/views/confirmation_code_view.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/header_with_description.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/terms_text.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class CreateAnAccountBody extends StatefulWidget {
  const CreateAnAccountBody({super.key});

  @override
  State<CreateAnAccountBody> createState() => _CreateAnAccountBodyState();
}

class _CreateAnAccountBodyState extends State<CreateAnAccountBody> {
  late TextEditingController emailController;

  bool isEmailValid = false;
  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    checkUserInput();
  }

  void checkUserInput() {
    emailController.addListener(
      () {
        String email = emailController.text;
        if (email.isEmail) {
          setState(() {
            isEmailValid = true;
          });
        } else {
          isEmailValid = false;
        }
      },
    );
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
            shrinkWrap: true,
            children: [
              HeaderWithDescription(
                icon: Assets.images.mailFill.svg(),
                title: 'create_an_account'.tr,
                description: 'account_verification_info'.tr,
              ),
              Gap(24.h),
              CustomTextFormField(
                label: 'email'.tr,
                textEditingController: emailController,
              ),
              Gap(8.h),
              Text(
                'phone_verification_info'.tr,
                style: AppTextStyles.kTextTeretiary12FontW400,
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
            right: 16.w,
            left: 16.w,
          ),
          child: BlocConsumer<CreateAnAccountCubit, CreateAnAccountState>(
            listener: (context, state) {
              if (state is RegisterUserNameSucess) {
                Get.toNamed(ConfirmationCodeView.id);
              } else if (state is RegisterUserNameFailure) {
                Get.snackbar('error'.tr, state.message);
              }
            },
            builder: (context, state) {
              return CustomButton(
                enabeled: isEmailValid,
                borderRadius: 21.r,
                isLoading: state is RegisterUserNameLoading,
                title: "continue".tr,
                onTap: () {
                  if (isEmailValid) {
                    LoginAsParentRequestBody requestBody =
                        LoginAsParentRequestBody(
                            username: emailController.text);
                    context
                        .read<CreateAnAccountCubit>()
                        .registerUserName(requestBody);
                  }
                },
              );
            },
          ),
        ),
        TermsText(),
        Gap(16.h),
      ],
    );
  }
}
