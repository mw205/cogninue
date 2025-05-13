import 'package:cogninue/core/models/parent_model.dart';
import 'package:cogninue/core/utils/helpers/local_storage_helper.dart';
import 'package:cogninue/features/authentication/data/models/login_as_parent_request_body.dart';
import 'package:cogninue/features/authentication/data/repos/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../utils/constants/app_strings.dart';

part 'auth_cubit.freezed.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this.repository) : super(AuthState.initial());

  AuthRepository repository;

  void loginAsParentWithUserName(LoginAsParentRequestBody requestBody) {
    emit(AuthState.loginLoading());

    repository.loginAsParent(requestBody).then(
      (value) {
        value.when(
          success: (parent) => emit(AuthState.loginSucess(parent)),
          failure: (failure) => emit(
            AuthState.loginFailure(
              failure.message,
            ),
          ),
        );
      },
    );
  }

  void logout() {
    LocalStorageHelper.deleteDataSecurely(AppStrings.kParentTokenKey);
    emit(AuthState.initial());
  }

  void loginAsParentWithGoogle() {
    //Todo : implement loginAsParentWithGoogle
  }

  void resetPassword() {
    //todo : implement resetPassword
  }

  Future<bool> isUserAuthenticated() async =>
      await LocalStorageHelper.readDataSecurely(AppStrings.kParentTokenKey) !=
      null;

  Future<bool> isUserVerified() async =>
      await LocalStorageHelper.readDataSecurely(AppStrings.kUserVerifiedKey) ==
      "true";
}
