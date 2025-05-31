part of 'add_child_step_cubit.dart';

@freezed
class AddChildStepState with _$AddChildStepState {
  const factory AddChildStepState.initial() = _Initial;

  // State when a photo is picked locally by the user (before upload)
  const factory AddChildStepState.localPhotoSelected({required File photo}) =
      LocalPhotoSelected;

  // States for child avatar upload
  const factory AddChildStepState.avatarUploadLoading() = AvatarUploadLoading;
  const factory AddChildStepState.avatarUploadSuccess(
          {required String avatarToken, required File uploadedPhoto}) =
      AvatarUploadSuccess; // Pass token and photo
  const factory AddChildStepState.avatarUploadFailure(String errorMessage) =
      AvatarUploadFailure;

  const factory AddChildStepState.addChildLoading() = AddChildLoading;
  const factory AddChildStepState.addChildSuccess() = AddChildSuccess;
  const factory AddChildStepState.addChildFailure(String errorMessage) =
      AddChildFailure;
}
