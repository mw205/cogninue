import 'dart:io';

import 'package:cogninue/core/models/gender_enum.dart';
import 'package:cogninue/core/models/update_profile_request_body.dart';
import 'package:cogninue/core/utils/helpers/date_time_helper.dart';
import 'package:cogninue/core/widgets/add_photo_step.dart';
import 'package:cogninue/core/widgets/enter_age_step.dart';
import 'package:cogninue/core/widgets/gender_selection_step.dart';
import 'package:cogninue/features/authentication/presentation/view_models/create_an_account_cubit/create_an_account_cubit.dart';
import 'package:cogninue/features/layout/presentation/views/layout_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/enter_name_step.dart';
import '../../../../../core/widgets/multi_step_form.dart';
import '../../../../../gen/colors.gen.dart';

class CreateAccountStepViewBody extends StatefulWidget {
  const CreateAccountStepViewBody({
    super.key,
    required this.email,
  });
  final String email;

  @override
  State<CreateAccountStepViewBody> createState() =>
      _CreateAccountStepViewBodyState();
}

class _CreateAccountStepViewBodyState extends State<CreateAccountStepViewBody> {
  late CreateAnAccountCubit cubit;
  int steps = 5;
  int activeStep = 1;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController passwordController;
  late TextEditingController ageController;
  late PageController pageController;
  Gender? selectedGender;
  File? photoToCrop;
  File? selectedImage;
  DateTime? selectedDateTime;
  String emailFromPreviousStep = "";
  UpdateProfileRequestBody? requestBody;

  String? avatarToken;
  bool isButtonEnabled = false;
  @override
  void initState() {
    cubit = context.read<CreateAnAccountCubit>();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    ageController = TextEditingController();
    passwordController = TextEditingController();
    pageController = PageController(initialPage: activeStep - 1);
    emailFromPreviousStep = widget.email;

    pageController.addListener(() {
      if (pageController.page?.round() != null &&
          (pageController.page!.round() + 1) != activeStep) {
        setState(() {
          activeStep = pageController.page!.round() + 1;
        });
      }
    });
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
    setState(() {
      selectedImage = image;
      isButtonEnabled = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Gap(52.h),
        Flexible(
          child: MultiStepForm(
            pageController: pageController,
            hasStepper: true,
            activeStep: activeStep,
            steps: 4,
            formPages: [
              EnterNameStep(
                firstNameController: firstNameController,
                lastNameController: lastNameController,
                onContinue: () {
                  requestBody?.name =
                      firstNameController.text + lastNameController.text;
                  increaseStep();
                },
                title: "whats_your_name".tr,
              ).animate().fadeIn(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  ),
              EnterAgeStep(
                title: "whats_your_age".tr,
                controller: ageController,
                onSelectDate: (date) {
                  selectedDateTime = date;
                },
                onContinue: increaseStep,
              ).animate().fadeIn(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  ),
              GenderSelectionStep(
                title: "select_your_gender".tr,
                onContinue: increaseStep,
                onGenderSelected: (gender) {
                  selectedGender = gender;
                },
              ).animate().fadeIn(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  ),
              AddPhotoStep(
                title: "add_your_photo".tr,
                onImageSelected: setSelectedImage,
                image: selectedImage,
              ).animate().fadeIn(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  ),
            ],
          ),
        ),
        activeStep == 4
            ? Padding(
                padding: EdgeInsets.all(16.h),
                child: BlocConsumer<CreateAnAccountCubit, CreateAnAccountState>(
                  listener: (context, state) {
                    if (state is UploadMediaFailure) {
                      Get.snackbar("error".tr, state.message);
                    }
                    if (state is ProfileUpdateFailure) {
                      Get.snackbar("error".tr, state.errorMessage);
                    }
                    if (state is UploadMediaSucess) {
                      requestBody = UpdateProfileRequestBody(
                        name:
                            "${firstNameController.text} ${lastNameController.text}",
                        email: emailFromPreviousStep,
                        avatar: state.mediaModel.token!,
                        gender: selectedGender!.name,
                        birthdate: selectedDateTime!.format('Y-m-d'),
                        password: passwordController.text,
                        passwordConfirmation: passwordController.text,
                      );
                      cubit.updateProfile(requestBody!);
                    }

                    if (state is ProfileUpdateSuccess) {
                      Get.offAllNamed(LayoutView.id);
                    }
                  },
                  builder: (context, state) {
                    return CustomButton(
                      enabeled: true,
                      borderRadius: 21.r,
                      title: "finish_setup".tr,
                      isLoading: state is UploadMediaLoading ||
                          state is ProfileUpdateLoading,
                      color: selectedImage != null
                          ? ColorName.primary
                          : ColorName.neutral80,
                      onTap: () {
                        if (selectedImage != null) {
                          cubit.uploadProfilePhoto(selectedImage!);
                        }
                      },
                    );
                  },
                ),
              )
            : SizedBox()
      ],
    );
  }
}
