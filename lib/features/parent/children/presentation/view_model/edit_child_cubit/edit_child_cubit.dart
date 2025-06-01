import 'dart:io';

import 'package:cogninue/features/parent/children/data/models/child_data_request_body.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../core/repos/media_repository.dart';
import '../../../data/repos/child_repository.dart';

part 'edit_child_cubit.freezed.dart';
part 'edit_child_state.dart';

class EditChildCubit extends Cubit<EditChildState> {
  EditChildCubit(
    this._childRepository,
    this._mediaRepository,
  ) : super(EditChildInitial());
  final ChildRepository _childRepository;
  final MediaRepository _mediaRepository;
  Future<void> uploadChildAvatar(File imageFile) async {
    emit(EditChildState.avatarUploadLoading());
    final result = await _mediaRepository.uploadMedia(imageFile);
    result.when(
      success: (mediaModel) {
        if (mediaModel.token != null) {
          emit(EditChildState.avatarUploadSuccess(
              avatarToken: mediaModel.token!, uploadedPhoto: imageFile));
        } else {
          emit(EditChildState.avatarUploadFailure("Media token is null"));
        }
      },
      failure: (error) {
        emit(EditChildState.avatarUploadFailure(error.message));
      },
    );
  }

  void editChild(
      {required ChildDataRequestBody requestBody, required String childId}) {
    emit(EditChildState.editChildLoading());
    _childRepository.editChild(childId, requestBody).then(
      (value) {
        value.when(
          success: (success) {
            emit(EditChildState.editChildSuccess());
          },
          failure: (failure) {
            emit(EditChildState.editChildFailure(failure.message));
          },
        );
      },
    );
  }
}
