part of 'add_child_step_cubit.dart';

@freezed
class AddChildStepState with _$AddChildStepState {
  const factory AddChildStepState.initial() = _Initial;

  const factory AddChildStepState.stepChanged({required int activeStep}) =
      StepChanged;
  const factory AddChildStepState.photoCaptured({required File photo}) =
      PhotoCaptured;
}

