import 'dart:io';

import 'package:cogninue/features/child/data/repos/child_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/models/add_child_request_body.dart';

part 'add_child_step_cubit.freezed.dart';
part 'add_child_step_state.dart';

class AddChildStepCubit extends Cubit<AddChildStepState> {
  AddChildStepCubit(this._childRepository) : super(AddChildStepState.initial());
  final ChildRepository _childRepository;
  void addChild(AddChildRequestBody requestBody) {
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
