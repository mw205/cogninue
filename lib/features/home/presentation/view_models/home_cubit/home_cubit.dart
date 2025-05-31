import 'package:cogninue/core/models/parent_model.dart';
import 'package:cogninue/core/repos/profile_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/data_sources/parent_local_data_sources.dart';

part 'home_cubit.freezed.dart';
part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._parentLocalDataSource, this._profileRepository)
      : super(HomeState.initial());
  final ParentLocalDataSource _parentLocalDataSource;
  final ProfileRepository _profileRepository;

  /// Fetches parent data, attempting to load from a local cache first,
  /// then from the profile repository if the cache is empty.
  ///
  /// Emits [HomeState.fetchParentDataLoading] when starting the fetch.
  /// Emits [HomeState.fetchParentDataSuccess] with the [ParentModel] if data is successfully retrieved
  /// either from the cache or the repository.
  /// Emits [HomeState.fetchParentDataFailure] with an error message if any part of the process fails.
  Future<void> fetchParentData() async {
    try {
      emit(const HomeState.fetchParentDataLoading());
      final parentModel = await _parentLocalDataSource.getCachedParent();
      if (parentModel != null) {
        emit(HomeState.fetchParentDataSuccess(parentModel));
      } else {
        emit(const HomeState.fetchParentDataLoading());
        _profileRepository.showProfile().then(
          (result) {
            result.when(
              success: (success) {
                emit(HomeState.fetchParentDataSuccess(success));
              },
              failure: (failure) {
                emit(
                  HomeState.fetchParentDataFailure(
                    failure.message,
                  ),
                );
              },
            );
          },
        );
      }
    } catch (e) {
      emit(HomeState.fetchParentDataFailure(
          "Failed to fetch parent data: ${e.toString()}"));
    }
  }

  void fetchChildrenList() {
    // emit(childrenListLoading)
    // emit(childrenListSuccess)
    // emit(childrenListFailure)
  }
}
