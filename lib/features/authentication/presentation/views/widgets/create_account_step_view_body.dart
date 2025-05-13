import 'dart:io';

import 'package:cogninue/core/models/gender_enum.dart';
import 'package:cogninue/core/models/update_profile_request_body.dart';
import 'package:cogninue/core/widgets/add_photo_step.dart';
import 'package:cogninue/core/widgets/enter_age_step.dart';
import 'package:cogninue/core/widgets/gender_selection_step.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/widgets/multi_step_form.dart';
import '../../../../../core/widgets/enter_name_step.dart';

class CreateAccountStepViewBody extends StatefulWidget {
  const CreateAccountStepViewBody({
    super.key,
  });

  @override
  State<CreateAccountStepViewBody> createState() =>
      _CreateAccountStepViewBodyState();
}

class _CreateAccountStepViewBodyState extends State<CreateAccountStepViewBody> {
  int steps = 5;
  int activeStep = 1;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController passwordController;
  late TextEditingController ageController;
  late PageController pageController;
  Gender? selectedGender;
  File? photoToCrop;
  File? selectedImage;
  DateTime? selectedDateTime;

  UpdateProfileRequestBody? requestBody;
  @override
  void initState() {
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    ageController = TextEditingController();
    passwordController = TextEditingController();
    pageController = PageController(initialPage: activeStep - 1);

    super.initState();
  }

  void increaseStep() {
    FocusScope.of(context).unfocus();
    pageController.nextPage(
      duration: Duration(milliseconds: 500),
      curve: Curves.easeIn,
    );
    setState(
      () {
        activeStep++;
      },
    );
  }

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      photoToCrop = File(image.path);
    }
  }

  void setSelectedImage(File image) {
    selectedImage = image;
    setState(() {
      // photo = selectedImage!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Gap(52.h),
        Flexible(
          child: MultiStepForm(
            pageController: pageController,
            hasStepper: true,
            activeStep: activeStep,
            steps: 4,
            formPages: [
              EnterNameStep(
                firstNameController: firstNameController,
                lastNameController: lastNameController,
                onContinue: () {
                  requestBody?.name =
                      firstNameController.text + lastNameController.text;
                  increaseStep();
                },
                title: "whats_your_name".tr,
              ).animate().fadeIn(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  ),
              EnterAgeStep(
                title: "whats_your_age".tr,
                controller: ageController,
                onSelectDate: (date) {
                  selectedDateTime = date;
                },
                onContinue: increaseStep,
              ).animate().fadeIn(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  ),
              GenderSelectionStep(
                title: "select_your_gender".tr,
                onContinue: increaseStep,
                onGenderSelected: (gender) {
                  selectedGender = gender;
                },
              ).animate().fadeIn(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  ),
              AddPhotoStep(
                title: "add_your_photo".tr,
                onImageSelected: (selectedImage) {
                  this.selectedImage = selectedImage;
                },
                image: selectedImage,
              ).animate().fadeIn(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  ),
            ],
          ),
        ),
      ],
    );
  }
}
