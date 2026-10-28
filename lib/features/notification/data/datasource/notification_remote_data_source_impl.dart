import '../models/notification_model.dart';
import 'notification_remote_data_source.dart';

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  @override
  Future<List<NotificationModel>> fetchNotifications() async {
    // Simulated network delay & payload
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      NotificationModel(
        notificationId: '1',
        title: 'New Ledger Entry',
        body: 'You received a new payment of \$150.00',
        isRead: false,
        createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
      NotificationModel(
        notificationId: '2',
        title: 'Security Alert',
        body: 'New login detected from an unrecognized device.',
        isRead: false,
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      ),
    ];
  }

  @override
  Future<void> markNotificationAsRead(String notificationId) async {
    await Future.delayed(const Duration(milliseconds: 200));
  }
}
