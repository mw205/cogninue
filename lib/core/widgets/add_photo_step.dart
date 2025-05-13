import 'dart:io';

import 'package:cogninue/core/utils/dialogs_utils.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/edit_photo_button.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/step_title.dart';
import 'package:cogninue/features/layout/presentation/views/layout_view.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AddPhotoStep extends StatefulWidget {
  const AddPhotoStep(
      {super.key, required this.onImageSelected, this.image, this.title});
  final void Function(File selectedImage) onImageSelected;
  final File? image;
  final String? title;
  @override
  State<AddPhotoStep> createState() => _AddPhotoStepState();
}

class _AddPhotoStepState extends State<AddPhotoStep> {
  GlobalKey cropperKey = GlobalKey();
  File? photoToCrop;
  File? selectedImage;

  late bool isButtonEnabled;

  @override
  void initState() {
    super.initState();
    isButtonEnabled = false;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        widget.title == null
            ? const SizedBox()
            : StepTitle(
                title: widget.title!,
              ),
        Expanded(
          child: EditPhotoButton(
            height: 200.r,
            width: 200.r,
            onPickImage: () async {
              ImagePicker picker = ImagePicker();
              Future<XFile?> imageXFile =
                  picker.pickImage(source: ImageSource.gallery);
              return imageXFile
                  .then((value) => value != null ? File(value.path) : null);
            },
            currentImage: selectedImage,
            onImageSelected: (selectedImage) {
              widget.onImageSelected(selectedImage);
            },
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
          ),
        ),
        Padding(
          padding: EdgeInsets.all(16.h),
          child: CustomButton(
            enabeled: isButtonEnabled,
            borderRadius: 21.r,
            title: "finish_setup".tr,
            color: isButtonEnabled ? ColorName.primary : ColorName.neutral80,
            onTap: isButtonEnabled
                ? () {
                    Get.offNamed(LayoutView.id);
                  }
                : null,
          ),
        )
      ],
    );
  }
}
