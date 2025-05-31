part of 'children_list_cubit.dart';

@freezed
class ChildrenListState with _$ChildrenListState {
  const factory ChildrenListState.initial() = ChildrenListInitial;

  const factory ChildrenListState.loading() = ChildrenListLoading;

  const factory ChildrenListState.loadingMore(List<ChildEntity> children) =
      ChildrenListLoadingMore;

  const factory ChildrenListState.success({
    required List<ChildEntity> children,
    required bool hasReachedMax,
  }) = ChildrenListSuccess;

  const factory ChildrenListState.failure(String message) = ChildrenListFailure;
}
