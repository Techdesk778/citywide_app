import 'package:equatable/equatable.dart';
import '../../domain/entities/notification_items.dart';

abstract class NotificationEvent extends Equatable {
  const NotificationEvent();

  @override
  List<Object?> get props => [];
}

class LoadNotificationsEvent extends NotificationEvent {}

class PushNotificationReceivedEvent extends NotificationEvent {
  final NotificationItem notification;

  const PushNotificationReceivedEvent(this.notification);

  @override
  List<Object?> get props => [notification];
}

class MarkAllAsReadEvent extends NotificationEvent {}
