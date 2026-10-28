import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/card_repository.dart';

class RevealCardDetailsUseCase implements UseCase<Map<String, String>, RevealCardDetailsParams> {
  final CardRepository repository;

  RevealCardDetailsUseCase(this.repository);

  @override
  Future<Either<Failure, Map<String, String>>> call(RevealCardDetailsParams params) async {
    final result = await repository.revealSensitiveDetails(
      cardId: params.cardId,
      pin: params.pin,
    );
    return result.fold(
      (error) => Left(ServerFailure(error)),
      (details) => Right(details),
    );
  }
}

class RevealCardDetailsParams {
  final String cardId;
  final String pin;

  const RevealCardDetailsParams({required this.cardId, required this.pin});
}
