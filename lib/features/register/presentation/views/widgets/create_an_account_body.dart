import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_app_bar_with_langauge_button.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/register/presentation/view_models/create_an_account_cubit/create_an_account_cubit.dart';
import 'package:cogninue/features/register/presentation/views/confirmation_code_view.dart';
import 'package:cogninue/features/register/presentation/views/widgets/icon_avatar.dart';
import 'package:cogninue/features/register/presentation/views/widgets/terms_text.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class CreateAnAccountBody extends StatelessWidget {
  const CreateAnAccountBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBarWithLanguageButton(),
        Gap(24.h),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            shrinkWrap: true,
            children: [
              Row(
                children: [
                  IconAvatar(
                    child: Assets.images.mailFill.svg(),
                  ),
                ],
              ),
              Gap(16.h),
              Text(
                'Create an account',
                style: AppTextStyles.kBlack28FontW600,
              ),
              Text(
                'We need it to verify your account and for that only: it will never appear on your profile.',
                style: AppTextStyles.kTextTeretiary16FontW400,
              ),
              Gap(24.h),
              CustomTextFormField(
                label: 'Email',
                textEditingController:
                    BlocProvider.of<CreateAnAccountCubit>(context)
                        .emailController,
              ),
              Gap(8.h),
              Text(
                'Hinge will send you a text with a verification code.',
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
          child: BlocBuilder<CreateAnAccountCubit, CreateAnAccountState>(
            builder: (context, state) {
              return CustomButton(
                enabeled: state is UserEnteredDataCorrectly,
                boarderRadius: 21.r,
                title: "Continue",
                onTap: () {
                  if (state is UserEnteredDataCorrectly) {
                    Get.toNamed(ConfirmationCodeView.id);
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
