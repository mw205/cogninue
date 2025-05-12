import 'package:cogninue/core/utils/helpers/local_storage_helper.dart';
import 'package:cogninue/features/authentication/data/models/login_as_parent_request_body.dart';
import 'package:cogninue/features/authentication/data/repos/login_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/utils/constants/app_strings.dart';

part 'login_cubit.freezed.dart';
part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.repository) : super(LoginState.initial());

  LoginRepository repository;

  void loginAsParentWithUserName(LoginAsParentRequestBody requestBody) {
    emit(LoginState.loginLoading());

    repository.loginAsParent(requestBody).then(
      (value) {
        value.when(
          success: (success) => emit(LoginState.loginSucess()),
          failure: (failure) => emit(
            LoginState.loginFailure(
              failure.message,
            ),
          ),
        );
      },
    );
  }

  void logout() {
    LocalStorageHelper.deleteDataSecurely(AppStrings.kParentTokenKey);
    emit(LoginState.initial());
  }

  void loginAsParentWithGoogle() {
    //Todo : implement loginAsParentWithGoogle
  }

  void resetPassword() {
    //todo : implement resetPassword
  }

  Future<bool> isUserAuthenticated() async {
    return await LocalStorageHelper.readDataSecurely(
          AppStrings.kParentTokenKey,
        ) !=
        null;
  }
}
