import 'dart:io';

import 'package:cogninue/core/models/media_model.dart';
import 'package:cogninue/core/models/parent_model.dart';
import 'package:cogninue/core/repos/media_repository.dart';
import 'package:cogninue/features/authentication/data/models/login_as_parent_request_body.dart';
import 'package:cogninue/features/authentication/data/repos/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/models/update_profile_request_body.dart';
import '../../../../../core/repos/profile_repository.dart';

part 'create_an_account_cubit.freezed.dart';
part 'create_an_account_state.dart';

class CreateAnAccountCubit extends Cubit<CreateAnAccountState> {
  CreateAnAccountCubit(
    this._loginRepository,
    this._mediaRepository,
    this._profileRepository,
  ) : super(CreateAnAccountState.initial());

  final AuthRepository _loginRepository;
  final MediaRepository _mediaRepository;
  final ProfileRepository _profileRepository;

  void registerUserName(LoginAsParentRequestBody requestBody) {
    emit(CreateAnAccountState.registerUserNameLoading());
    _loginRepository.loginAsParent(requestBody).then(
      (value) {
        value.when(
          success: (success) =>
              emit(CreateAnAccountState.registerUserNameSuccess(success)),
          failure: (failure) => emit(
            CreateAnAccountState.registerUserNameFailure(failure.message),
          ),
        );
      },
    );
  }

  void uploadProfilePhoto(File image) {
    CreateAnAccountState.uploadMediaLoading();
    _mediaRepository.uploadMedia(image).then(
          (value) => value.when(
            success: (success) => emit(
              CreateAnAccountState.uploadMediaSuccess(success),
            ),
            failure: (failure) => emit(
              CreateAnAccountState.uploadMediaFailure(failure.message),
            ),
          ),
        );
  }

  void updateProfile(UpdateProfileRequestBody requestBody) {
    emit(CreateAnAccountState.profileUpdateLoading());

    _profileRepository.updateProfile(requestBody).then(
      (value) {
        value.when(
          success: (success) {
            emit(CreateAnAccountState.profileUpdateSuccess());
          },
          failure: (failure) {
            emit(
              CreateAnAccountState.profileUpdateFailure(
                failure.message,
              ),
            );
          },
        );
      },
    );
  }
}
