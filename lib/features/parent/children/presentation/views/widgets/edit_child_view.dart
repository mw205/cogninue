import 'dart:io';

import 'package:cogninue/core/models/child_model.dart';
import 'package:cogninue/core/models/gender_enum.dart';
import 'package:cogninue/core/utils/helpers/date_time_helper.dart';
import 'package:cogninue/features/parent/children/presentation/views/widgets/enter_password_and_username_step.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../../../../../../core/utils/dialogs_utils.dart';
import '../../../../../../core/widgets/edit_photo_button.dart';
import '../../../../../../core/widgets/enter_age_step.dart';
import '../../../../../../core/widgets/enter_name_step.dart';
import '../../../../../../core/widgets/gender_selection_step.dart';
import '../../../../../../core/widgets/multi_step_form.dart';
import '../../../../../../gen/colors.gen.dart';
import '../../../data/models/child_data_request_body.dart';
import '../../view_model/edit_child_cubit/edit_child_cubit.dart';

class EditChildView extends StatefulWidget {
  const EditChildView({super.key, required this.child});
  final ChildModel child;
  @override
  State<EditChildView> createState() => _EditChildViewState();
}

class _EditChildViewState extends State<EditChildView> {
  GlobalKey cropperKey = GlobalKey();
  int steps = 4;
  int activeStep = 1;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController passwordController;
  late TextEditingController ageController;
  late PageController pageController;
  File? photoToCrop;
  File? selectedImage;

  Gender? selectedGender;
  DateTime? birthDate;
  String? avatarToken;
  File? photo;

  @override
  void initState() {
    firstNameController =
        TextEditingController(text: widget.child.name!.split(" ").first);
    lastNameController =
        TextEditingController(text: widget.child.name!.split(" ").last);
    passwordController = TextEditingController();
    ageController = TextEditingController();
    pageController = PageController(initialPage: activeStep - 1);
    selectedGender =
        widget.child.gender == "male" ? Gender.male : Gender.female;
    birthDate = widget.child.birthdate;
    super.initState();
  }

  /// Goes to the next step in the multi-step form and increases the activeStep counter
  /// by one. This also unfocuses the keyboard.
  ///
  /// This is called when the user taps on the "Next" button in a step.
  ///
  /// The [PageController.nextPage] is used to animate the transition to the next
  /// page. The [Duration] and [Curve] are used to control the animation speed and
  /// curve.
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

  /// Opens the gallery to select an image, and sets [photoToCrop] to the
  /// selected image if it is not null.

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      photoToCrop = File(image.path);
    }
  }

  /// Sets [selectedImage] to the given [image], and updates the state accordingly.
  /// If [photo] is not null, it also triggers the avatar upload process using
  /// [EditChildCubit.uploadChildAvatar].
  void setSelectedImage(File image) {
    selectedImage = image;
    setState(() {
      photo = selectedImage!;
    });
    if (photo != null) {
      context.read<EditChildCubit>().uploadChildAvatar(photo!);
    }
  }

  /// Navigates to the previous step in the multi-step form and decreases the activeStep counter
  /// by one. This also unfocuses the keyboard.
  ///
  /// This is called when the user taps on the "Previous" button in a step.
  ///
  /// The [PageController.previousPage] is used to animate the transition to the previous
  /// page. The [Duration] and [Curve] are used to control the animation speed and
  /// curve.
  ///
  /// The method only allows moving to a previous step if the current step count
  /// is greater than one.

  void decreaseStep() {
    //to close the keyboard
    Get.focusScope?.unfocus();
    if (steps > 1) {
      pageController.previousPage(
        duration: Duration(milliseconds: 500),
        curve: Curves.easeIn,
      );
      setState(
        () {
          activeStep--;
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditChildCubit, EditChildState>(
      listener: (context, state) {
        state.whenOrNull(
          avatarUploadSuccess: (token, uploadedPhoto) {
            setState(() {
              avatarToken = token;
            });
          },
          avatarUploadFailure: (errorMessage) {
            Get.snackbar("Avatar Upload Failed", errorMessage);
          },
          editChildSuccess: () {
            Get.back();
          },
          editChildFailure: (message) {
            Get.snackbar("Error", "Failed to add child: $message");
          },
        );
      },
      builder: (context, state) {
        return ModalProgressHUD(
          color: ColorName.primary,
          inAsyncCall:
              state is AvatarUploadLoading || state is EditChildLoading,
          child: Scaffold(
            body: MultiStepForm(
              title: "edit_child".tr,
              pageController: pageController,
              steps: steps,
              activeStep: activeStep,
              onStepBackPressed: () {},
              addPhotoButtonBuilder: (context) {
                return EditPhotoButton(
                  onPickImage: () async {
                    ImagePicker picker = ImagePicker();
                    Future<XFile?> imageXFile =
                        picker.pickImage(source: ImageSource.gallery);
                    return imageXFile.then(
                        (value) => value != null ? File(value.path) : null);
                  },
                  currentImage: selectedImage,
                  onImageSelected: setSelectedImage,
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
                );
              },
              formPages: [
                EnterNameStep(
                  onContinue: () {
                    increaseStep();
                  },
                  firstNameController: firstNameController,
                  lastNameController: lastNameController,
                ).animate().fadeIn(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeIn,
                    ),
                EnterPasswordAndUsernameStep(
                  onContinue: () {
                    increaseStep();
                  },
                  passwordController: passwordController,
                ).animate().fadeIn(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeIn,
                    ),
                GenderSelectionStep(
                  onContinue: () {
                    increaseStep();
                  },
                  onGenderSelected: (gender) {
                    selectedGender = gender;
                  },
                ).animate().fadeIn(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeIn,
                    ),
                EnterAgeStep(
                  onContinue: () {
                    if (selectedImage != null) {}
                    ChildDataRequestBody requestBody = ChildDataRequestBody(
                      name:
                          "${firstNameController.text} ${lastNameController.text}",
                      password: passwordController.text,
                      passwordConfirmation: passwordController.text,
                      gender: selectedGender!.name,
                      birthdate: birthDate!.format("YYYY-MM-dd"),
                      avatar: avatarToken,
                    );
                    BlocProvider.of<EditChildCubit>(context).editChild(
                      requestBody: requestBody,
                      childId: widget.child.id!.toString(),
                    );
                  },
                  onSelectDate: (newDate) {
                    birthDate = newDate;
                  },
                  controller: ageController,
                ).animate().fadeIn(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeIn,
                    ),
              ],
            ),
          ),
        );
      },
    );
  }
}
