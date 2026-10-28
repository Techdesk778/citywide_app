import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import '../entities/feature_item.dart';
import '../repositories/more_repository.dart';

class GetMoreFeatures implements UseCase<List<FeatureItemEntity>, NoParams> {
  final MoreRepository repository;

  GetMoreFeatures(this.repository);

  @override
  Future<Either<Failure, List<FeatureItemEntity>>> call(NoParams params) async {
    return await repository.getMoreFeatures();
  }
}
