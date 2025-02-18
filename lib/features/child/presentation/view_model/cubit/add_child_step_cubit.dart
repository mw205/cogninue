import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

part 'add_child_step_state.dart';
part 'add_child_step_cubit.freezed.dart';

class AddChildStepCubit extends Cubit<AddChildStepState> {
  AddChildStepCubit() : super(AddChildStepState.initial());
  int steps = 1;
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController userNameController = TextEditingController();
  PageController pageController = PageController();
  File? photoToCrop;
  File? selectedImage;

  void increaseStep() {
    //to close the keyboard
    Get.focusScope?.unfocus();
    pageController.nextPage(
      duration: Duration(milliseconds: 500),
      curve: Curves.easeIn,
    );
    emit(StepChanged(activeStep: ++steps));
  }

  void decreaseStep() {
    //to close the keyboard
    Get.focusScope?.unfocus();
    if (steps > 1) {
      pageController.previousPage(
        duration: Duration(milliseconds: 500),
        curve: Curves.easeIn,
      );
      emit(StepChanged(activeStep: --steps));
    }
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
    emit(PhotoCaptured(photo: selectedImage!));
  }
}
