import 'package:cogninue/core/models/child_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../features/parent/children/data/repos/child_repository.dart';

part 'child_details_cubit.freezed.dart';
part 'child_details_state.dart';

class ChildDetailsCubit extends Cubit<ChildDetailsState> {
  ChildDetailsCubit(this._childRepository) : super(ChildDetailsState.initial());
  final ChildRepository _childRepository;
  void fetchDetails(String id) {
    emit(ChildDetailsState.loading());
    _childRepository.showChild(id).then(
      (value) {
        value.when(
          success: (success) {
            emit(ChildDetailsState.success(success));
          },
          failure: (failure) {
            emit(ChildDetailsState.failure(failure.message));
          },
        );
      },
    );
  }

  void deleteChild(String id) {
    emit(ChildDetailsState.loading());
    _childRepository.showChild(id).then(
      (value) {
        value.when(
          success: (success) {
            emit(ChildDetailsState.success(success));
          },
          failure: (failure) {
            emit(ChildDetailsState.failure(failure.message));
          },
        );
      },
    );
  }
}
