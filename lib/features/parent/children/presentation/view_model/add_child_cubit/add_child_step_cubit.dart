import 'dart:io';

import 'package:cogninue/features/parent/children/data/repos/child_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../core/repos/media_repository.dart';
import '../../../data/models/child_data_request_body.dart';

part 'add_child_step_cubit.freezed.dart';
part 'add_child_step_state.dart';

class AddChildStepCubit extends Cubit<AddChildStepState> {
  AddChildStepCubit(this._childRepository, this._mediaRepository)
      : super(AddChildStepState.initial());
  final ChildRepository _childRepository;
  final MediaRepository _mediaRepository;
  Future<void> uploadChildAvatar(File imageFile) async {
    emit(AddChildStepState.avatarUploadLoading());
    final result = await _mediaRepository.uploadMedia(imageFile);
    result.when(
      success: (mediaModel) {
        if (mediaModel.token != null) {
          emit(AddChildStepState.avatarUploadSuccess(
              avatarToken: mediaModel.token!, uploadedPhoto: imageFile));
        } else {
          emit(AddChildStepState.avatarUploadFailure("Media token is null"));
        }
      },
      failure: (error) {
        emit(AddChildStepState.avatarUploadFailure(error.message));
      },
    );
  }

  void addChild(ChildDataRequestBody requestBody) {
    emit(AddChildStepState.addChildLoading());
    _childRepository.addChild(requestBody).then(
      (value) {
        value.when(
          success: (success) {
            emit(AddChildStepState.addChildSuccess());
          },
          failure: (failure) {
            emit(AddChildStepState.addChildFailure(failure.message));
          },
        );
      },
    );
  }
}
