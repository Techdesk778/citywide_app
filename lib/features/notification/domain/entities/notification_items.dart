import 'package:equatable/equatable.dart';

class NotificationItem extends Equatable{
  final String notificationId;
  final String title;
  final String body;
  final bool isRead;
  final DateTime createdAt;

  const NotificationItem({
    required this.notificationId,
    required this.title,
    required this.body,
    required this.isRead,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [notificationId, title, body, isRead, createdAt];
}