import 'dart:io';

import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/step_title.dart';
import 'package:cogninue/features/home/presentation/views/home_view.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:image_picker/image_picker.dart';

class AddPhotoStep extends StatefulWidget {
  const AddPhotoStep({super.key});

  @override
  State<AddPhotoStep> createState() => _AddPhotoStepState();
}

class _AddPhotoStepState extends State<AddPhotoStep> {
  bool isButtonEnabled = false;
  File? _selectedImage;

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
        isButtonEnabled = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          StepTitle(title: "Add Your Photo"),
          Gap(139.h),
          GestureDetector(
            onTap: _pickImage,
            child: CircleAvatar(
              radius: 128.r,
              backgroundColor: ColorName.surfaceContainerPrimary,
              backgroundImage:
                  _selectedImage != null ? FileImage(_selectedImage!) : null,
              child: _selectedImage == null
                  ? Assets.images.personInGrayCircle.svg()
                  : null,
            ),
          ),
          Gap(123.h),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: CustomButton(
              enabeled: isButtonEnabled,
              borderRadius: 21.r,
              title: "Finish Setup",
              color: isButtonEnabled ? ColorName.primary : ColorName.neutral80,
              onTap: isButtonEnabled
                  ? () {
                      Get.toNamed(HomeView.id);
                    }
                  : null,
            ),
          )
        ],
      ),
    );
  }
}
