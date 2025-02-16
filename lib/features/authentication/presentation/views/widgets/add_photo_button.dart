import 'package:cogninue/core/utils/dialogs_utils.dart';
import 'package:cogninue/features/authentication/presentation/view_models/create_account_steps_cubit/create_account_steps_cubit.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddPhotoButton extends StatefulWidget {
  const AddPhotoButton({super.key, required this.onAddPhotoTap});
  final Future<void> Function() onAddPhotoTap;
  @override
  State<AddPhotoButton> createState() => _AddPhotoButtonState();
}

class _AddPhotoButtonState extends State<AddPhotoButton> {
  late CreateAccountStepsCubit createAccountStepsCubit;
  GlobalKey cropperKey = GlobalKey();
  @override
  void initState() {
    super.initState();
    createAccountStepsCubit = BlocProvider.of<CreateAccountStepsCubit>(context);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () async {
          await widget.onAddPhotoTap();
          if (createAccountStepsCubit.photoToCrop != null) {
            await DialogsUtils.openCropperDialog(
              image: createAccountStepsCubit.photoToCrop!,
              cropperKey: cropperKey,
              onSetPhoto: (image) {
                createAccountStepsCubit.setSelectedImage(image);
              },
            );
          }
        },
        child: Container(
          width: 256.r, // Diameter = 2 * radius
          height: 256.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: ColorName.surfaceContainerPrimary, // Background color
            image: createAccountStepsCubit.selectedImage != null
                ? DecorationImage(
                    image: FileImage(createAccountStepsCubit.selectedImage!),
                    fit: BoxFit
                        .fitWidth, // Ensures image covers the whole circle
                  )
                : null,
          ),
          child: createAccountStepsCubit.selectedImage == null
              ? Center(
                  child: Assets.images.personInGrayCircle.svg()) // Placeholder
              : null,
        ));
  }
}
