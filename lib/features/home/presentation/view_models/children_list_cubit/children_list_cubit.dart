import 'package:cogninue/features/home/data/repos/children_list_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/models/child_entity.dart';

part 'children_list_cubit.freezed.dart';
part 'children_list_state.dart';

class ChildrenListCubit extends Cubit<ChildrenListState> {
  ChildrenListCubit(this._repo) : super(ChildrenListState.initial());
  final ChildrenListRepo _repo;
  int _nextPage = 1;
  bool _isLoading = false;

  List<ChildEntity>? _children;
  bool _hasReachedMax = false;
  List<ChildEntity>? get children => _children;
  bool get hasReachedMax => _hasReachedMax;
  bool get isLoading => _isLoading;
  void fetchChildrenList() {
    _children = [];
    if (_isLoading || _hasReachedMax) return;
    _isLoading = true;
    if (_nextPage == 1) {
      emit(ChildrenListState.loading());
    } else {
      emit(ChildrenListState.loadingMore(_children!));
    }

    try {
      _repo.getChildrenList(_nextPage).then(
        (value) {
          value.when(
            success: (newChildren) {
              _isLoading = false;
              if (newChildren.isEmpty) {
                _hasReachedMax = true;
              }
              _children!.addAll(newChildren);
              emit(
                ChildrenListState.success(
                  children: _children!,
                  hasReachedMax: _hasReachedMax,
                ),
              );
              _nextPage++;
            },
            failure: (failure) {
              _isLoading = false;
              emit(ChildrenListState.failure(failure.message));
            },
          );
        },
      );
    } on Exception catch (e) {
      _isLoading = false;
      emit(ChildrenListState.failure('An unexpected error occurred: $e'));
    }
  }
}
