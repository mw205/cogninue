part of 'child_details_cubit.dart';

@freezed
class ChildDetailsState with _$ChildDetailsState {
  const factory ChildDetailsState.initial() = _Initial;
  const factory ChildDetailsState.success(ChildModel child) =
      ChildDetailsSuccess;
  const factory ChildDetailsState.failure(String message) = ChildDetailsFailure;
  const factory ChildDetailsState.loading() = ChildDetailsLoading;
  const factory ChildDetailsState.childDeleted() = ChildDeleted;
}
