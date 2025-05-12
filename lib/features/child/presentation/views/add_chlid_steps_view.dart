import 'dart:io';

import 'package:cogninue/core/widgets/multi_step_form.dart';
import 'package:cogninue/features/child/presentation/views/widgets/enter_child_age_step.dart';
import 'package:cogninue/features/child/presentation/views/widgets/enter_child_gender_step.dart';
import 'package:cogninue/features/child/presentation/views/widgets/enter_child_name.dart';
import 'package:cogninue/features/child/presentation/views/widgets/enter_password_and_username_step.dart';
import 'package:cogninue/features/child/presentation/views/widgets/enter_serial_number_step.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/widgets/edit_photo_button.dart';

class AddChlidStepsView extends StatefulWidget {
  const AddChlidStepsView({
    super.key,
  });

  @override
  State<AddChlidStepsView> createState() => _AddChlidStepsViewState();
}

class _AddChlidStepsViewState extends State<AddChlidStepsView> {
  int steps = 5;
  int activeStep = 1;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController passwordController;
  late TextEditingController userNameController;
  late TextEditingController serialNumberController;
  late PageController pageController;
  File? photoToCrop;
  File? selectedImage;

  @override
  void initState() {
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    passwordController = TextEditingController();
    userNameController = TextEditingController();
    serialNumberController = TextEditingController();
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
    return Scaffold(
      body: MultiStepForm(
        title: "add_new_child".tr,
        pageController: pageController,
        steps: steps,
        activeStep: activeStep,
        onStepBackPressed: () {},
        addPhotoButtonBuilder: (context) {
          return EditPhotoButton(
            onPickImage: () {
              return Future(() => null);
            },
            onImageSelected: (selectedImage) {},
            currentImage: selectedImage,
            onCropImage: (imageToCrop) {
              return Future(() => null);
            },
          );
        },
        formPages: [
          EnterChildNameStep(
            firstNameController: firstNameController,
            lastNameController: lastNameController,
          ).animate().fadeIn(
                duration: Duration(milliseconds: 500),
                curve: Curves.easeIn,
              ),
          EnterPasswordAndPasswordStep(
            passwordController: passwordController,
            userNameController: userNameController,
          ).animate().fadeIn(
                duration: Duration(milliseconds: 500),
                curve: Curves.easeIn,
              ),
          EnterSerialNumberStep(
            serialNumberController: serialNumberController,
          ).animate().fadeIn(
                duration: Duration(milliseconds: 500),
                curve: Curves.easeIn,
              ),
          EnterChildGenderStep().animate().fadeIn(
                duration: Duration(milliseconds: 500),
                curve: Curves.easeIn,
              ),
          EnterChildAgeStep().animate().fadeIn(
                duration: Duration(milliseconds: 500),
                curve: Curves.easeIn,
              ),
        ],
      ),
    );
  }

  void decreaseStep() {
    //to close the keyboard
    Get.focusScope?.unfocus();
    if (steps > 1) {
      pageController.previousPage(
        duration: Duration(milliseconds: 500),
        curve: Curves.easeIn,
      );
      setState(
        () {
          activeStep--;
        },
      );
    }
  }
}
