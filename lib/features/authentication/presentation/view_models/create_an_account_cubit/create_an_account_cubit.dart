import 'package:cogninue/core/models/parent_model.dart';
import 'package:cogninue/features/authentication/data/models/login_as_parent_request_body.dart';
import 'package:cogninue/features/authentication/data/repos/login_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_an_account_cubit.freezed.dart';
part 'create_an_account_state.dart';

class CreateAnAccountCubit extends Cubit<CreateAnAccountState> {
  CreateAnAccountCubit(this._loginRepository)
      : super(CreateAnAccountState.initial());

  final LoginRepository _loginRepository;
  void registerUserName(LoginAsParentRequestBody requestBody) {
    emit(CreateAnAccountState.registerUserNameLoading());
    _loginRepository.loginAsParent(requestBody).then(
      (value) {
        value.when(
          success: (success) =>
              emit(CreateAnAccountState.registerUserNameSuccess(success)),
          failure: (failure) => emit(
            CreateAnAccountState.registerUserNameFailure(failure.message),
          ),
        );
      },
    );
  }
}
