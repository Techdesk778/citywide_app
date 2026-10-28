import 'package:bloc_test/bloc_test.dart';
import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:citywide_dev/features/home/domain/entities/home_banner.dart';
import 'package:citywide_dev/features/home/domain/usecases/get_home_banners.dart';
import 'package:citywide_dev/features/home/presentation/bloc/home_bloc.dart';
import 'package:citywide_dev/features/home/presentation/bloc/home_event.dart';
import 'package:citywide_dev/features/home/presentation/bloc/home_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetHomeBanners extends Mock implements GetHomeBanners {}

void main() {
  late HomeBloc bloc;
  late MockGetHomeBanners mockGetHomeBanners;

  setUpAll(() {
    registerFallbackValue(NoParams());
  });

  setUp(() {
    mockGetHomeBanners = MockGetHomeBanners();
    bloc = HomeBloc(getHomeBanners: mockGetHomeBanners);
  });

  tearDown(() {
    bloc.close();
  });

  const tBanners = [
    HomeBanner(bannerId: '1', title: 'Banner 1', imageUrl: 'url1'),
  ];

  test('initial state should be HomeInitial', () {
    expect(bloc.state, HomeInitial());
  });

  group('FetchHomeData', () {
    blocTest<HomeBloc, HomeState>(
      'should emit [HomeLoading, HomeLoaded] when data is gotten successfully',
      build: () {
        when(() => mockGetHomeBanners(any()))
            .thenAnswer((_) async => const Right<Failure, List<HomeBanner>>(tBanners));
        return bloc;
      },
      act: (bloc) => bloc.add(FetchHomeData()),
      expect: () => [
        HomeLoading(),
        const HomeLoaded(banners: tBanners),
      ],
    );

    blocTest<HomeBloc, HomeState>(
      'should emit [HomeLoading, HomeError] when getting data fails',
      build: () {
        when(() => mockGetHomeBanners(any()))
            .thenAnswer((_) async => const Left<Failure, List<HomeBanner>>(ServerFailure('Server error')));
        return bloc;
      },
      act: (bloc) => bloc.add(FetchHomeData()),
      expect: () => [
        HomeLoading(),
        const HomeError('Server error'),
      ],
    );
  });

  group('HomeStarted', () {
    blocTest<HomeBloc, HomeState>(
      'should add FetchHomeData when HomeStarted is added',
      build: () {
        when(() => mockGetHomeBanners(any()))
            .thenAnswer((_) async => const Right<Failure, List<HomeBanner>>(tBanners));
        return bloc;
      },
      act: (bloc) => bloc.add(HomeStarted()),
      expect: () => [
        HomeLoading(),
        const HomeLoaded(banners: tBanners),
      ],
    );
  });
}
