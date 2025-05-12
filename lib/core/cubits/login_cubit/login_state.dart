part of 'login_cubit.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial() = _Initial;
  const factory LoginState.userAuthenticated() = UserAuthenticated;
  const factory LoginState.userUnAuthenticated() = UserUnAuthenticated;
  const factory LoginState.loginSucess(ParentModel parent) = LoginSuccess;
  const factory LoginState.loginLoading() = LoginLoading;
  const factory LoginState.loginFailure(String message) = LoginFailure;
}
