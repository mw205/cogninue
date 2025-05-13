part of 'auth_cubit.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.userAuthenticated() = UserAuthenticated;
  const factory AuthState.userUnAuthenticated() = UserUnAuthenticated;
  const factory AuthState.loginSucess(ParentModel parent) = LoginSuccess;
  const factory AuthState.loginLoading() = LoginLoading;
  const factory AuthState.loginFailure(String message) = LoginFailure;
}
