part of 'code_verification_cubit.dart';

@freezed
class CodeVerificationState with _$CodeVerificationState {
  const factory CodeVerificationState.initial() = _Initial;
  const factory CodeVerificationState.loading() = CodeVerificationLoading;
  const factory CodeVerificationState.success(ParentModel parent) =
      CodeVerificationSuccess;
  const factory CodeVerificationState.failure(String errorMessage) =
      CodeVerificationFailure;
  const factory CodeVerificationState.loadingResendCode() = ResendCodeLoading;
  const factory CodeVerificationState.successResendCode(String message) =
      ResendCodeSuccess;
  const factory CodeVerificationState.failureResendCode(String message) =
      ResendCodeFailure;
}
