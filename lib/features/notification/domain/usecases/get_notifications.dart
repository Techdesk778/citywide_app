import 'package:citywide_dev/features/notification/domain/repositories/notification_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/failures/failure.dart';
import '../entities/notification_items.dart';

class GetNotifications {
  final NotificationRepository repository;

  GetNotifications(this.repository);

  Future<Either<Failure, List<NotificationItem>>> call() async {
    return await repository.getNotification();
  }
}
