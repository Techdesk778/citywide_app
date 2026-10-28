import '../models/notification_model.dart';

abstract class NotificationRemoteDataSource {
  Future<List<NotificationModel>> fetchNotifications();
  Future<void> markNotificationAsRead(String notificationId);
}
