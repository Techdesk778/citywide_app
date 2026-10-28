import 'package:citywide_dev/features/auth/domain/entities/app_user.dart';
import 'package:citywide_dev/features/auth/domain/repo/auth_repository.dart';
import 'package:citywide_dev/features/auth/domain/usecases/login_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late LoginUseCase useCase;
  late MockAuthRepository mockRepository;

  setUp(() {
    mockRepository = MockAuthRepository();
    useCase = LoginUseCase(mockRepository);
  });

  const tEmail = 'test@example.com';
  const tPassword = 'password123';
  const tUser = UserEntity(
    userId: '1',
    surname: 'Doe',
    firstName: 'John',
    email: tEmail,
  );

  test('should call login on repository with correct parameters', () async {
    // Arrange
    when(() => mockRepository.login(email: any(named: 'email'), password: any(named: 'password')))
        .thenAnswer((_) async => const Right(tUser));

    // Act
    final result = await useCase(const LoginParams(email: tEmail, password: tPassword));

    // Assert
    expect(result, const Right(tUser));
    verify(() => mockRepository.login(email: tEmail, password: tPassword)).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
