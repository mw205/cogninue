part of 'home_cubit.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState.initial() = _Initial;
  const factory HomeState.fetchParentDataSuccess(ParentModel parent) =
      FetchParentDataSuccess;
  const factory HomeState.fetchParentDataFailure(String errorMessage) =
      FetchParentDataFailure;
  const factory HomeState.fetchParentDataLoading() = FetchParentDataLoading;
}
