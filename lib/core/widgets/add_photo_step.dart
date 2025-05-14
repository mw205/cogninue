import 'dart:io';

import 'package:cogninue/core/utils/dialogs_utils.dart';
import 'package:cogninue/core/widgets/edit_photo_button.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/step_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

class AddPhotoStep extends StatefulWidget {
  const AddPhotoStep({
    super.key,
    required this.onImageSelected,
    this.image,
    this.title,
  });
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

  bool _isPickingImage = false;

  @override
  void initState() {
    super.initState();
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
              if (_isPickingImage) {
                return null;
              }
              setState(() {
                _isPickingImage = true;
              });
              try {
                Future<XFile?> imageXFile =
                    picker.pickImage(source: ImageSource.gallery);
                return imageXFile
                    .then((value) => value != null ? File(value.path) : null);
              } finally {
                setState(() {
                  _isPickingImage = false;
                });
              }
            },
            currentImage: selectedImage,
            onImageSelected: (selectedImage) {
              widget.onImageSelected(selectedImage);
            },
            onCropImage: (imageToCrop) async {
              await DialogsUtils.openCropperDialog(
                image: imageToCrop,
                cropperKey: cropperKey,
                onSetPhoto: (selectedImage) {
                  setState(() {
                    this.selectedImage = selectedImage;
                  });
                },
              );
              return selectedImage;
            },
          ),
        ),
      ],
    );
  }
}
