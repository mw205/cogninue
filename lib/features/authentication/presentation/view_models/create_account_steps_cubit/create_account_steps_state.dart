part of 'create_account_steps_cubit.dart';

@freezed
class CreateAccountStepsState with _$CreateAccountStepsState {
  const factory CreateAccountStepsState.initial() = _Initial;
  const factory CreateAccountStepsState.stepChanged({required int activeStep}) =
      StepChanged;
  const factory CreateAccountStepsState.photoCaptured({required File photo}) =
      PhotoCaptured;
}
