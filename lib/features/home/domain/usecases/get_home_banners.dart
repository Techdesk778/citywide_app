import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/home_banner.dart';
import '../repositories/home_repository.dart';

class GetHomeBanners implements UseCase<List<HomeBanner>, NoParams> {
  final HomeRepository repository;

  GetHomeBanners(this.repository);

  @override
  Future<Either<Failure, List<HomeBanner>>> call(NoParams params) async {
    return await repository.getHomeBanners();
  }
}
