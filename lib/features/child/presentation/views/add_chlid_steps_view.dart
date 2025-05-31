import 'dart:io';

import 'package:cogninue/core/models/gender_enum.dart';
import 'package:cogninue/core/utils/helpers/date_time_helper.dart';
import 'package:cogninue/core/widgets/enter_age_step.dart';
import 'package:cogninue/core/widgets/enter_name_step.dart';
import 'package:cogninue/core/widgets/multi_step_form.dart';
import 'package:cogninue/features/child/data/models/add_child_request_body.dart';
import 'package:cogninue/features/child/presentation/views/widgets/enter_password_and_username_step.dart';
import 'package:cogninue/features/child/presentation/views/widgets/enter_serial_number_step.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/utils/dialogs_utils.dart';
import '../../../../core/widgets/edit_photo_button.dart';
import '../../../../core/widgets/gender_selection_step.dart';
import '../view_model/add_child_cubit/add_child_step_cubit.dart';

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
  late TextEditingController ageController;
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
    ageController = TextEditingController();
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
            onContinue: () {
              increaseStep();
            },
            firstNameController: firstNameController,
            lastNameController: lastNameController,
          ).animate().fadeIn(
                duration: Duration(milliseconds: 500),
                curve: Curves.easeIn,
              ),
          EnterPasswordAndPasswordStep(
            onContinue: () {
              increaseStep();
            },
            passwordController: passwordController,
            userNameController: userNameController,
          ).animate().fadeIn(
                duration: Duration(milliseconds: 500),
                curve: Curves.easeIn,
              ),
          EnterSerialNumberStep(
            onContinue: () {
              increaseStep();
            },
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
            onContinue: () {
              if (selectedImage != null) {}
              AddChildRequestBody requestBody = AddChildRequestBody(
                name: "${firstNameController.text} ${lastNameController.text}",
                username: userNameController.text,
                password: passwordController.text,
                passwordConfirmation: passwordController.text,
                gender: selectedGender!.name,
                birthdate: birthDate!.format("YYYY-MM-dd"),
                deviceSerialNumber: serialNumberController.text,
              );
              BlocProvider.of<AddChildStepCubit>(context).addChild(requestBody);
            },
            onSelectDate: (newDate) {
              birthDate = newDate;
            },
            controller: ageController,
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
