import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/notification_items.dart';
import '../../domain/usecases/get_notifications.dart';
import 'notification_event.dart';
import 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final GetNotifications getNotifications;

  NotificationBloc({required this.getNotifications})
      : super(const NotificationState()) {
    on<LoadNotificationsEvent>(_onLoadNotifications);
    on<PushNotificationReceivedEvent>(_onPushReceived);
    on<MarkAllAsReadEvent>(_onMarkAllAsRead);
  }

  Future<void> _onLoadNotifications(
      LoadNotificationsEvent event,
      Emitter<NotificationState> emit,
      ) async {
    emit(state.copyWith(status: NotificationStatus.loading));
    final result = await getNotifications();
    result.fold(
          (failure) => emit(state.copyWith(
        status: NotificationStatus.error,
        errorMessage: failure.message,
      )),
          (items) => emit(state.copyWith(
        status: NotificationStatus.loaded,
        notifications: items,
      )),
    );
  }

  void _onPushReceived(
      PushNotificationReceivedEvent event,
      Emitter<NotificationState> emit,
      ) {
    final updatedList = List<NotificationItem>.from(state.notifications)
      ..insert(0, event.notification);
    emit(state.copyWith(notifications: updatedList));
  }

  void _onMarkAllAsRead(
      MarkAllAsReadEvent event,
      Emitter<NotificationState> emit,
      ) {
    final updatedList = state.notifications.map((item) {
      return NotificationItem(
        notificationId: item.notificationId,
        title: item.title,
        body: item.body,
        isRead: true,
        createdAt: item.createdAt,
      );
    }).toList();
    emit(state.copyWith(notifications: updatedList));
  }
}
