import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_account_steps_state.dart';
part 'create_account_steps_cubit.freezed.dart';

class CreateAccountStepsCubit extends Cubit<CreateAccountStepsState> {
  CreateAccountStepsCubit() : super(CreateAccountStepsState.initial());
  int steps = 1;
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  PageController pageController = PageController();

  void increaseStep() {
    pageController.nextPage(
      duration: Duration(milliseconds: 500),
      curve: Curves.easeIn,
    );
    emit(StepChanged(activeStep: ++steps));
  }

  void decreaseStep() {
    if (steps > 1) {
      pageController.previousPage(
        duration: Duration(milliseconds: 500),
        curve: Curves.easeIn,
      );
      emit(StepChanged(activeStep: --steps));
    }
  }
}
