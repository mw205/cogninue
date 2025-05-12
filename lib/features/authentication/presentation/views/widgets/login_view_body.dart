import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_app_bar.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/core/widgets/logo.dart';
import 'package:cogninue/features/authentication/data/models/login_as_parent_request_body.dart';
import 'package:cogninue/features/authentication/presentation/view_models/login_cubit/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../layout/presentation/views/layout_view.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  bool isButtonEnabled = false;
  late LoginCubit loginCubit;

  late TextEditingController userNameController;
  late TextEditingController passwordController;
  @override
  void initState() {
    super.initState();
    loginCubit = BlocProvider.of<LoginCubit>(context);
    userNameController = TextEditingController();
    doesUserEnterUsername();
  }

  void doesUserEnterUsername() {
    userNameController.addListener(updateButtonState);
  }

  void updateButtonState() {
    setState(
      () {
        isButtonEnabled = userNameController.text.isNotEmpty;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(),
        Expanded(
          child: SingleChildScrollView(
            physics: NeverScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Logo(),
                  Gap(50.h),
                  CustomTextFormField(
                    textEditingController: userNameController,
                    label: "user_name".tr,
                  ),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton(
                      onPressed: () {},
                      child: Text(
                        "need_help".tr,
                        style: AppTextStyles.kPrimary16FontW500,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 50.0, right: 16, left: 16),
          child: BlocConsumer<LoginCubit, LoginState>(
            listener: (context, state) {
              if (state is LoginFailure) {
                Get.snackbar("error".tr, state.message);
              } else if (state is LoginSuccess) {
                Get.offNamed(LayoutView.id);
              }
            },
            builder: (context, state) {
              return CustomButton(
                enabeled: isButtonEnabled,
                onTap: () {
                  if (state is LoginLoading == false) {
                    LoginAsParentRequestBody requestBody =
                        LoginAsParentRequestBody(
                      username: userNameController.text,
                    );
                    loginCubit.loginAsParentWithUserName(requestBody);
                  }
                },
                isLoading: state is LoginLoading,
                title: "login".tr,
              );
            },
          ),
        ),
      ],
    );
  }
}
