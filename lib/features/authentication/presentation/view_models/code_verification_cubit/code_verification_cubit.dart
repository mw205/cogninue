import 'package:cogninue/core/models/parent_model.dart';
import 'package:cogninue/features/authentication/data/repos/login_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'code_verification_cubit.freezed.dart';
part 'code_verification_state.dart';

class CodeVerificationCubit extends Cubit<CodeVerificationState> {
  CodeVerificationCubit(this.repository)
      : super(CodeVerificationState.initial());
  LoginRepository repository;
  void verifyCode(String code) {
    emit(CodeVerificationState.loading());
    repository.verifyCode(code).then(
      (value) {
        value.when(
          success: (parent) => emit(CodeVerificationState.success(parent)),
          failure: (failure) =>
              emit(CodeVerificationState.failure(failure.message)),
        );
      },
    );
  }

  void resendCode() {
    emit(CodeVerificationState.loadingResendCode());
    repository.resendCode().then(
      (value) {
        value.when(
          success: (message) =>
              emit(CodeVerificationState.successResendCode(message)),
          failure: (failure) =>
              emit(CodeVerificationState.failureResendCode(failure.message)),
        );
      },
    );
  }
}
