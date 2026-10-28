import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../../domain/entities/home_banner.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<HomeBanner>>> getHomeBanners() async {
    try {
      final banners = await remoteDataSource.getHomeBanners();
      return Right(banners);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
