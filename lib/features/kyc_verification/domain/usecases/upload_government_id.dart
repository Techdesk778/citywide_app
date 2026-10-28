import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../entities/verification_document.dart';
import '../repositories/kyc_repository.dart';

class UploadGovernmentIdParams extends Equatable {
  final DocumentType documentType;
  final String documentNumber;
  final String filePath;
  final DateTime? expiryDate;

  const UploadGovernmentIdParams({
    required this.documentType,
    required this.documentNumber,
    required this.filePath,
    this.expiryDate,
  });

  @override
  List<Object?> get props => [documentType, documentNumber, filePath, expiryDate];
}

class UploadGovernmentId implements UseCase<VerificationDocument, UploadGovernmentIdParams> {
  final KYCRepository repository;

  UploadGovernmentId(this.repository);

  @override
  Future<Either<Failure, VerificationDocument>> call(UploadGovernmentIdParams params) async {
    return await repository.uploadGovernmentId(
      documentType: params.documentType,
      documentNumber: params.documentNumber,
      filePath: params.filePath,
      expiryDate: params.expiryDate,
    );
  }
}
