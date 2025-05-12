import 'dart:io';

import 'package:cogninue/features/authentication/presentation/views/widgets/add_photo_step.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/enter_age_step.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/enter_password_step.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/gender_selection_step.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/widgets/multi_step_form.dart';
import 'enter_name_step.dart';

class CreateAccountStepViewBody extends StatefulWidget {
  const CreateAccountStepViewBody({
    super.key,
  });

  @override
  State<CreateAccountStepViewBody> createState() =>
      _CreateAccountStepViewBodyState();
}

class _CreateAccountStepViewBodyState extends State<CreateAccountStepViewBody> {
  int steps = 1;
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  PageController pageController = PageController();
  File? photoToCrop;
  File? selectedImage;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(52.h),
        MultiStepForm(
          pageController: pageController,
          steps: 5,
          activeStep: steps,
          formPages: [
            EnterNameStep().animate().fadeIn(
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeIn,
                ),
            EnterAgeStep().animate().fadeIn(
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeIn,
                ),
            EnterPasswordStep().animate().fadeIn(
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeIn,
                ),
            GenderSelectionStep().animate().fadeIn(
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeIn,
                ),
            AddPhotoStep().animate().fadeIn(
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeIn,
                ),
          ],
        ),
      ],
    );
  }
}
