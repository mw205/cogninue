import 'package:cogninue/core/utils/dialogs_utils.dart';
import 'package:cogninue/features/child/presentation/view_model/add_child_cubit/add_child_step_cubit.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddChildPhotoButton extends StatefulWidget {
  const AddChildPhotoButton({super.key, required this.onAddPhotoTap});
  final Future<void> Function() onAddPhotoTap;
  @override
  State<AddChildPhotoButton> createState() => _AddChildPhotoButtonState();
}

class _AddChildPhotoButtonState extends State<AddChildPhotoButton> {
  late AddChildStepCubit addChildStepsCubit;
  GlobalKey cropperKey = GlobalKey();
  @override
  void initState() {
    super.initState();
    addChildStepsCubit = BlocProvider.of<AddChildStepCubit>(context);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await widget.onAddPhotoTap();
        if (addChildStepsCubit.photoToCrop != null) {
          await DialogsUtils.openCropperDialog(
            image: addChildStepsCubit.photoToCrop!,
            cropperKey: cropperKey,
            onSetPhoto: (image) {
              addChildStepsCubit.setSelectedImage(image);
            },
          );
        }
      },
      child: Container(
        width: 150.r, // Diameter = 2 * radius
        height: 150.r,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: ColorName.surfaceContainerPrimary, // Background color
          image: addChildStepsCubit.selectedImage != null
              ? DecorationImage(
                  image: FileImage(addChildStepsCubit.selectedImage!),
                  fit: BoxFit.fitWidth, // Ensures image covers the whole circle
                )
              : null,
        ),
        child: addChildStepsCubit.selectedImage == null
            ? Center(
                child: Assets.images.personInGrayCircle.svg()) // Placeholder
            : null,
      ),
    );
  }
}
