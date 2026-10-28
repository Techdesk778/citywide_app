import 'package:bloc_test/bloc_test.dart';
import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/features/notification/domain/entities/notification_items.dart';
import 'package:citywide_dev/features/notification/domain/usecases/get_notifications.dart';
import 'package:citywide_dev/features/notification/presentation/bloc/notification_bloc.dart';
import 'package:citywide_dev/features/notification/presentation/bloc/notification_event.dart';
import 'package:citywide_dev/features/notification/presentation/bloc/notification_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetNotifications extends Mock implements GetNotifications {}

void main() {
  late NotificationBloc bloc;
  late MockGetNotifications mockGetNotifications;

  setUp(() {
    mockGetNotifications = MockGetNotifications();
    bloc = NotificationBloc(getNotifications: mockGetNotifications);
  });

  tearDown(() {
    bloc.close();
  });

  final tNotification = NotificationItem(
    notificationId: '1',
    title: 'Test',
    body: 'Test Body',
    isRead: false,
    createdAt: DateTime(2026, 9, 5),
  );

  test('initial state should be initial', () {
    expect(bloc.state, const NotificationState());
  });

  group('LoadNotificationsEvent', () {
    blocTest<NotificationBloc, NotificationState>(
      'should emit [loading, loaded] when data is gotten successfully',
      build: () {
        when(() => mockGetNotifications()).thenAnswer((_) async => Right([tNotification]));
        return bloc;
      },
      act: (bloc) => bloc.add(LoadNotificationsEvent()),
      expect: () => [
        const NotificationState(status: NotificationStatus.loading),
        NotificationState(
          status: NotificationStatus.loaded,
          notifications: [tNotification],
        ),
      ],
    );

    blocTest<NotificationBloc, NotificationState>(
      'should emit [loading, error] when getting data fails',
      build: () {
        when(() => mockGetNotifications()).thenAnswer((_) async => const Left(ServerFailure('failure')));
        return bloc;
      },
      act: (bloc) => bloc.add(LoadNotificationsEvent()),
      expect: () => [
        const NotificationState(status: NotificationStatus.loading),
        const NotificationState(
          status: NotificationStatus.error,
          errorMessage: 'failure',
        ),
      ],
    );
  });

  group('MarkAllAsReadEvent', () {
    final tNotifications = [
      tNotification,
      NotificationItem(
        notificationId: '2',
        title: 'Test 2',
        body: 'Body 2',
        isRead: false,
        createdAt: DateTime(2026, 9, 5),
      ),
    ];

    blocTest<NotificationBloc, NotificationState>(
      'should emit updated list with all items read',
      build: () => bloc,
      seed: () => NotificationState(
        status: NotificationStatus.loaded,
        notifications: tNotifications,
      ),
      act: (bloc) => bloc.add(MarkAllAsReadEvent()),
      expect: () => [
        NotificationState(
          status: NotificationStatus.loaded,
          notifications: tNotifications.map((e) => NotificationItem(
            notificationId: e.notificationId,
            title: e.title,
            body: e.body,
            isRead: true,
            createdAt: e.createdAt,
          )).toList(),
        ),
      ],
    );
  });
}
