import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_app_bar_with_langauge_button.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/authentication/presentation/view_models/login_cubit/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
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
        CustomAppBarWithLanguageButton(),
        Expanded(
          child: ListView(
            children: [
              CustomTextFormField(
                label: "email".tr,
              ),
              CustomTextFormField(
                label: "password",
                obscureText: true,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "forgot_password".tr,
                      style: AppTextStyles.kPrimary16FontW500,
                    ),
                  )
                ],
              )
            ],
          ),
        ),
        CustomButton(
          enabeled: isButtonEnabled,
          onTap: () {},
          title: "login".tr,
        ),
      ],
    );
  }
}
