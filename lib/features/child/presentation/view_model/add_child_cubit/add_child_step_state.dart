part of 'add_child_step_cubit.dart';

@freezed
class AddChildStepState with _$AddChildStepState {
  const factory AddChildStepState.initial() = _Initial;

  const factory AddChildStepState.photoCaptured({required File photo}) =
      PhotoCaptured;

  const factory AddChildStepState.addChildLoading() = AddChildLoading;
  const factory AddChildStepState.addChildSuccess() = AddChildSuccess;
  const factory AddChildStepState.addChildFailure(String errorMessage) =
      AddChildFailure;
}
