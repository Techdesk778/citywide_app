import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../entities/ajo_group.dart';
import '../repositories/ajo_repository.dart';

class CreateCooperativeParams extends Equatable {
  final String name;
  final bool isCacRegistered;
  final String? cacCertificateUrl;
  final ContributionFrequency frequency;
  final String adminUserId;
  final String adminName;
  final List<String> invitedPhoneNumbers;

  const CreateCooperativeParams({
    required this.name,
    required this.isCacRegistered,
    this.cacCertificateUrl,
    required this.frequency,
    required this.adminUserId,
    required this.adminName,
    required this.invitedPhoneNumbers,
  });

  @override
  List<Object?> get props => [
        name,
        isCacRegistered,
        cacCertificateUrl,
        frequency,
        adminUserId,
        adminName,
        invitedPhoneNumbers,
      ];
}

class CreateCooperativeGroup implements UseCase<AjoGroupEntity, CreateCooperativeParams> {
  final AjoRepository repository;

  CreateCooperativeGroup(this.repository);

  @override
  Future<Either<Failure, AjoGroupEntity>> call(CreateCooperativeParams params) async {
    return await repository.createCooperativeGroup(
      name: params.name,
      isCacRegistered: params.isCacRegistered,
      cacCertificateUrl: params.cacCertificateUrl,
      frequency: params.frequency,
      adminUserId: params.adminUserId,
      adminName: params.adminName,
      invitedPhoneNumbers: params.invitedPhoneNumbers,
    );
  }
}
