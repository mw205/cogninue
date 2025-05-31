part of 'edit_child_cubit.dart';

@freezed
sealed class EditChildState with _$EditChildState {
  const factory EditChildState.initial() = EditChildInitial;

  // State when a photo is picked locally by the user (before upload)
  const factory EditChildState.localPhotoSelected({required File photo}) =
      LocalPhotoSelected;

  // States for child avatar upload
  const factory EditChildState.avatarUploadLoading() = AvatarUploadLoading;
  const factory EditChildState.avatarUploadSuccess(
          {required String avatarToken, required File uploadedPhoto}) =
      AvatarUploadSuccess; // Pass token and photo
  const factory EditChildState.avatarUploadFailure(String errorMessage) =
      AvatarUploadFailure;

  const factory EditChildState.editChildLoading() = EditChildLoading;
  const factory EditChildState.editChildSuccess() = EditChildSuccess;
  const factory EditChildState.editChildFailure(String errorMessage) =
      EditChildFailure;
}
