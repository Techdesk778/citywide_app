import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../entities/home_banner.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<HomeBanner>>> getHomeBanners();
}
