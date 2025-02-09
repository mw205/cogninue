import 'package:cogninue/features/authentication/presentation/view_models/create_account_steps_cubit/create_account_steps_cubit.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddPhotoButton extends StatefulWidget {
  const AddPhotoButton({super.key, required this.onAddPhotoTap});
  final VoidCallback onAddPhotoTap;
  @override
  State<AddPhotoButton> createState() => _AddPhotoButtonState();
}

class _AddPhotoButtonState extends State<AddPhotoButton> {
  late CreateAccountStepsCubit createAccountStepsCubit;

  @override
  void initState() {
    super.initState();
    createAccountStepsCubit = BlocProvider.of<CreateAccountStepsCubit>(context);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onAddPhotoTap,
      child: CircleAvatar(
        radius: 128.r,
        backgroundColor: ColorName.surfaceContainerPrimary,
        backgroundImage: createAccountStepsCubit.selectedImage != null
            ? FileImage(createAccountStepsCubit.selectedImage!)
            : null,
        child: createAccountStepsCubit.selectedImage == null
            ? Assets.images.personInGrayCircle.svg()
            : null,
      ),
    );
  }
}
