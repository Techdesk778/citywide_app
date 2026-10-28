import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/kyc_status.dart';
import '../repositories/profile_repository.dart';

class SubmitKYCDocument implements UseCase<KYCStatus, SubmitKYCParams> {
  final ProfileRepository repository;

  SubmitKYCDocument(this.repository);

  @override
  Future<Either<Failure, KYCStatus>> call(SubmitKYCParams params) async {
    return await repository.submitKYCDocument(
      documentType: params.documentType,
      documentPath: params.documentPath,
    );
  }
}

class SubmitKYCParams {
  final String documentType;
  final String documentPath;

  const SubmitKYCParams({required this.documentType, required this.documentPath});
}
