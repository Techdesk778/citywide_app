import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../entities/notification_items.dart';

abstract class NotificationRepository {
  Future<Either<Failure, List<NotificationItem>>> getNotification();
  Future<Either<Failure, void>> markAsRead(String notificationId);
}
