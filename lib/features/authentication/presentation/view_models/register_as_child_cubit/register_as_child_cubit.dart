import 'package:cogninue/features/authentication/data/models/login_as_child_request_body.dart';
import 'package:cogninue/features/authentication/data/repos/register_child_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_as_child_cubit.freezed.dart';
part 'register_as_child_state.dart';

class RegisterAsChildCubit extends Cubit<RegisterAsChildState> {
  RegisterAsChildCubit(this.repository) : super(RegisterAsChildState.initial());
  RegisterChildRepository repository;
  void registerAsChild(LoginAsChildRequestBody requestBody) {
    emit(RegisterAsChildState.loading());

    repository.loginAsChild(requestBody).then(
      (value) {
        value.when(
          success: (success) => emit(RegisterAsChildState.success()),
          failure: (failure) => emit(
            RegisterAsChildState.failure(
              failure.message,
            ),
          ),
        );
      },
    );
  }
}
