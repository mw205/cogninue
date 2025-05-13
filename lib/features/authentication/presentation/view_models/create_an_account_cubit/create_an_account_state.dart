part of 'create_an_account_cubit.dart';

@freezed
class CreateAnAccountState with _$CreateAnAccountState {
  const factory CreateAnAccountState.initial() = _Initial;
  const factory CreateAnAccountState.registerUserNameLoading() =
      RegisterUserNameLoading;
  const factory CreateAnAccountState.registerUserNameSuccess(
    ParentModel parentModel,
  ) = RegisterUserNameSucess;
  const factory CreateAnAccountState.registerUserNameFailure(
    String message,
  ) = RegisterUserNameFailure;
  const factory CreateAnAccountState.uploadMediaLoading() = UploadMediaLoading;
  const factory CreateAnAccountState.uploadMediaSuccess(
    MediaModel mediaModel,
  ) = UploadMediaSucess;
  const factory CreateAnAccountState.uploadMediaFailure(
    String message,
  ) = UploadMediaFailure;



  const factory CreateAnAccountState.profileUpdateLoading() =
      ProfileUpdateLoading;
  const factory CreateAnAccountState.profileUpdateFailure(
      String errorMessage) = ProfileUpdateFailure;
  const factory CreateAnAccountState.profileUpdateSuccess() =
      ProfileUpdateSuccess;
}
