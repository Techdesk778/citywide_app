import 'package:citywide_dev/features/notification/data/models/notification_model.dart';
import 'package:citywide_dev/features/notification/domain/entities/notification_items.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final tDate = DateTime(2026, 9, 5);
  final tNotificationModel = NotificationModel(
    notificationId: '1',
    title: 'Test',
    body: 'Test Body',
    isRead: false,
    createdAt: tDate,
  );

  group('NotificationModel', () {
    test('should be a subclass of NotificationItem', () {
      expect(tNotificationModel, isA<NotificationItem>());
    });

    test('fromJson should return a valid model', () {
      final Map<String, dynamic> jsonMap = {
        'notificationId': '1',
        'title': 'Test',
        'body': 'Test Body',
        'isRead': false,
        'createdAt': tDate.toIso8601String(),
      };

      final result = NotificationModel.fromJson(jsonMap);

      expect(result, tNotificationModel);
    });

    test('toJson should return a JSON map containing the proper data', () {
      final result = tNotificationModel.toJson();

      final expectedMap = {
        'notificationId': '1',
        'title': 'Test',
        'body': 'Test Body',
        'isRead': false,
        'createdAt': tDate.toIso8601String(),
      };

      expect(result, expectedMap);
    });
  });
}
