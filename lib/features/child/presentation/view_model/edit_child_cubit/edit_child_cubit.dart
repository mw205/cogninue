import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../home/data/models/child_entity.dart';

part 'edit_child_cubit.freezed.dart';
part 'edit_child_state.dart';

class EditChildCubit extends Cubit<EditChildState> {
  EditChildCubit({required ChildEntity child}) : super(EditChildInitial()) {
    _initFields(child);
  }
  int steps = 1;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  PageController pageController = PageController();

  late String gender;
  late DateTime birthDate;
  File? photo;
  File? photoToCrop;
  File? selectedImage;

  void _initFields(ChildEntity child) {
    firstNameController =
        TextEditingController(text: child.name!.split(' ')[0]);
    lastNameController = TextEditingController(text: child.name!.split(' ')[1]);
    birthDate = DateTime.now();
    photo = File(child.image!);
    gender = "male";
  }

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
/*
BlocProvider (
provide : () => EditChildCubit(child),
child: childDetailsView

)

 */
