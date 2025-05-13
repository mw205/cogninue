import 'dart:io';

import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditPhotoButton extends StatefulWidget {
  const EditPhotoButton(
      {super.key,
      this.currentImage,
      required this.onPickImage,
      this.onCropImage,
      required this.onImageSelected,
      this.height,
      this.width});
  final File? currentImage;
  final Future<File?> Function() onPickImage;
  final Future<File?> Function(File imageToCrop)? onCropImage;
  final void Function(File selectedImage) onImageSelected;
  final double? height;
  final double? width;

  @override
  State<EditPhotoButton> createState() => _EditPhotoButtonState();
}

class _EditPhotoButtonState extends State<EditPhotoButton> {
  GlobalKey cropperKey = GlobalKey();
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        File? pickedFile = await widget.onPickImage();
        if (pickedFile != null) {
          File? imageToSet;
          if (widget.onCropImage != null) {
            // If a cropper callback is provided, use it
            imageToSet = await widget.onCropImage!(pickedFile);
          } else {
            // Otherwise, use the picked file directly
            imageToSet = pickedFile;
          }

          if (imageToSet != null) {
            widget.onImageSelected(imageToSet);
          }
        }
      },
      child: Container(
        width: widget.width ?? 150.r,
        height: widget.height ?? 150.r,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: ColorName.surfaceContainerPrimary,
          image: widget.currentImage != null
              ? DecorationImage(
                  image: FileImage(widget.currentImage!),
                  fit: BoxFit.fitWidth,
                )
              : null,
        ),
        child: widget.currentImage == null
            ? Center(
                child: Assets.images.personInGrayCircle.svg()) // Placeholder
            : null,
      ),
    );
  }
}
