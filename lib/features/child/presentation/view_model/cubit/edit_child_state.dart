part of 'edit_child_cubit.dart';

@freezed
sealed class EditChildState with _$EditChildState {
  const factory EditChildState.initial() = EditChildInitial;
    const factory EditChildState.stepChanged({required int activeStep}) =
      StepChanged;
  const factory EditChildState.photoCaptured({required File photo}) =
      PhotoCaptured;
}
