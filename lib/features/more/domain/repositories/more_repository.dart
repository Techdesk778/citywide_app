import 'package:citywide_dev/core/failures/failure.dart';
import 'package:dartz/dartz.dart';
import '../entities/feature_item.dart';

abstract class MoreRepository {
  Future<Either<Failure, List<FeatureItemEntity>>> getMoreFeatures();
}
