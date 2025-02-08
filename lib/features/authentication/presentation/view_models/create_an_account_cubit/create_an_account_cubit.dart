import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get/get.dart';

part 'create_an_account_cubit.freezed.dart';
part 'create_an_account_state.dart';

class CreateAnAccountCubit extends Cubit<CreateAnAccountState> {
  CreateAnAccountCubit() : super(CreateAnAccountState.initial());
  TextEditingController emailController = TextEditingController();
  void checkUserInput() {
    emailController.addListener(() {
      String email = emailController.text;
      if (email.isEmail) {
        emit(CreateAnAccountState.userEnteredDataCorrectly());
      } else {
        emit(CreateAnAccountState.userEnteredDataIncorrectly());
      }
    });
  }
}
