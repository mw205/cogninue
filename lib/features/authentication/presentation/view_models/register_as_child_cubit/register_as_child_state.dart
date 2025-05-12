part of 'register_as_child_cubit.dart';

@freezed
class RegisterAsChildState with _$RegisterAsChildState {
  const factory RegisterAsChildState.initial() = _Initial;
  const factory RegisterAsChildState.loading() = RegisterAsChildLoading;
  const factory RegisterAsChildState.success() = RegisterAsChildSuccess;
  const factory RegisterAsChildState.failure(String errorMessage) =
      RegisterAsChildFailure;
}
