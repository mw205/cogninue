import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/features/authentication/presentation/view_models/create_account_steps_cubit/create_account_steps_cubit.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/add_photo_button.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/step_title.dart';
import 'package:cogninue/features/layout/presentation/views/layout_view.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AddPhotoStep extends StatefulWidget {
  const AddPhotoStep({super.key});

  @override
  State<AddPhotoStep> createState() => _AddPhotoStepState();
}

class _AddPhotoStepState extends State<AddPhotoStep> {
  GlobalKey cropperKey = GlobalKey();

  late CreateAccountStepsCubit createAccountStepsCubit;
  @override
  void initState() {
    super.initState();
    createAccountStepsCubit = context.read<CreateAccountStepsCubit>();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateAccountStepsCubit, CreateAccountStepsState>(
      builder: (context, state) {
        var isButtonEnabled = state is PhotoCaptured;
        return Column(
          children: [
            StepTitle(title: "add_your_photo".tr),
            Expanded(
              child: AddPhotoButton(
                onAddPhotoTap: () async {
                  await createAccountStepsCubit.pickImage();
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.h),
              child: CustomButton(
                enabeled: isButtonEnabled,
                borderRadius: 21.r,
                title: "finish_setup".tr,
                color:
                    isButtonEnabled ? ColorName.primary : ColorName.neutral80,
                onTap: isButtonEnabled
                    ? () {
                        Get.offNamed(LayoutView.id);
                      }
                    : null,
              ),
            )
          ],
        );
      },
    );
  }
}
