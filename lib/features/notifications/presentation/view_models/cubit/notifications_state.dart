part of 'notifications_cubit.dart';

@freezed
class NotificationsState with _$NotificationsState {
  const factory NotificationsState.initial() = _Initial;
  const factory NotificationsState.loading() = NotificationLoading;
  const factory NotificationsState.success(
      List<NotificationModel> notifications) = NotificationSuccess;
  const factory NotificationsState.failure(String message) =
      NotificationFailure;
}
