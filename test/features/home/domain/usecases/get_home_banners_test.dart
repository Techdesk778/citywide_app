import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:citywide_dev/features/home/domain/entities/home_banner.dart';
import 'package:citywide_dev/features/home/domain/repositories/home_repository.dart';
import 'package:citywide_dev/features/home/domain/usecases/get_home_banners.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHomeRepository extends Mock implements HomeRepository {}

void main() {
  late GetHomeBanners useCase;
  late MockHomeRepository mockRepository;

  setUp(() {
    mockRepository = MockHomeRepository();
    useCase = GetHomeBanners(mockRepository);
  });

  const tBanners = [
    HomeBanner(bannerId: '1', title: 'Banner 1', imageUrl: 'url1'),
    HomeBanner(bannerId: '2', title: 'Banner 2', imageUrl: 'url2'),
  ];

  test('should call getHomeBanners on repository', () async {
    // Arrange
    when(() => mockRepository.getHomeBanners())
        .thenAnswer((_) async => const Right<Failure, List<HomeBanner>>(tBanners));

    // Act
    final result = await useCase(NoParams());

    // Assert
    expect(result, const Right<Failure, List<HomeBanner>>(tBanners));
    verify(() => mockRepository.getHomeBanners()).called(1);
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return Failure when repository call fails', () async {
    // Arrange
    const tFailure = ServerFailure('Server error');
    when(() => mockRepository.getHomeBanners())
        .thenAnswer((_) async => const Left<Failure, List<HomeBanner>>(tFailure));

    // Act
    final result = await useCase(NoParams());

    // Assert
    expect(result, const Left<Failure, List<HomeBanner>>(tFailure));
    verify(() => mockRepository.getHomeBanners()).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
