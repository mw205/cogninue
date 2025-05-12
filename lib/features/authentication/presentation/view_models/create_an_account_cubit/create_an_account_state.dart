part of 'create_an_account_cubit.dart';

@freezed
class CreateAnAccountState with _$CreateAnAccountState {
  const factory CreateAnAccountState.initial() = _Initial;
  const factory CreateAnAccountState.registerUserNameLoading() =
      RegisterUserNameLoading;
  const factory CreateAnAccountState.registerUserNameSuccess(
    ParentModel parentModel,
  ) = RegisterUserNameSucess;
  const factory CreateAnAccountState.registerUserNameFailure(
    String message,
  ) = RegisterUserNameFailure;
}
