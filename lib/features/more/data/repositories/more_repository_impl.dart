import 'package:citywide_dev/core/failures/failure.dart';
import 'package:dartz/dartz.dart';
import '../../domain/entities/feature_item.dart';
import '../../domain/repositories/more_repository.dart';
import '../datasources/more_remote_data_source.dart';

class MoreRepositoryImpl implements MoreRepository {
  final MoreRemoteDataSource remoteDataSource;

  MoreRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<FeatureItemEntity>>> getMoreFeatures() async {
    try {
      final features = await remoteDataSource.getMoreFeatures();
      return Right(features);
    } catch (e) {
      return Left(ServerFailure('Failed to load features: $e'));
    }
  }
}
