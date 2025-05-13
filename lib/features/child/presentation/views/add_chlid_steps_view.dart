import 'dart:io';

import 'package:cogninue/core/models/gender_enum.dart';
import 'package:cogninue/core/widgets/enter_age_step.dart';
import 'package:cogninue/core/widgets/enter_name_step.dart';
import 'package:cogninue/core/widgets/multi_step_form.dart';
import 'package:cogninue/features/child/presentation/views/widgets/enter_password_and_username_step.dart';
import 'package:cogninue/features/child/presentation/views/widgets/enter_serial_number_step.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/utils/dialogs_utils.dart';
import '../../../../core/widgets/edit_photo_button.dart';
import '../../../../core/widgets/gender_selection_step.dart';

class AddChildStepsView extends StatefulWidget {
  const AddChildStepsView({
    super.key,
  });

  @override
  State<AddChildStepsView> createState() => _AddChildStepsViewState();
}

class _AddChildStepsViewState extends State<AddChildStepsView> {
  GlobalKey cropperKey = GlobalKey();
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

  Gender? selectedGender;
  DateTime? birthDate;

  File? photo;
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
      photo = selectedImage!;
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
            onPickImage: () async {
              ImagePicker picker = ImagePicker();
              Future<XFile?> imageXFile =
                  picker.pickImage(source: ImageSource.gallery);
              return imageXFile
                  .then((value) => value != null ? File(value.path) : null);
            },
            currentImage: selectedImage,
            onImageSelected: setSelectedImage,
            onCropImage: (imageToCrop) {
              DialogsUtils.openCropperDialog(
                image: imageToCrop,
                cropperKey: cropperKey,
                onSetPhoto: (selectedImage) {
                  setState(() {
                    this.selectedImage = selectedImage;
                  });
                },
              );
              return Future(() => null);
            },
          );
        },
        formPages: [
          EnterNameStep(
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
          GenderSelectionStep(
            onContinue: () {
              increaseStep();
            },
            onGenderSelected: (gender) {
              selectedGender = gender;
            },
          ).animate().fadeIn(
                duration: Duration(milliseconds: 500),
                curve: Curves.easeIn,
              ),
          EnterAgeStep(
            onSelectDate: (newDate) {
              birthDate = newDate;
            },
            controller: TextEditingController(),
          ).animate().fadeIn(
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
