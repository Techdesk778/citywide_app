import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../entities/ajo_group.dart';
import '../repositories/ajo_repository.dart';

class CreateThriftParams extends Equatable {
  final String name;
  final ContributionFrequency frequency;
  final String autoDebitDay;
  final double fixedAmount;
  final String adminUserId;
  final String adminName;
  final List<String> invitedPhoneNumbers;

  const CreateThriftParams({
    required this.name,
    required this.frequency,
    required this.autoDebitDay,
    required this.fixedAmount,
    required this.adminUserId,
    required this.adminName,
    required this.invitedPhoneNumbers,
  });

  @override
  List<Object?> get props => [
        name,
        frequency,
        autoDebitDay,
        fixedAmount,
        adminUserId,
        adminName,
        invitedPhoneNumbers,
      ];
}

class CreateThriftGroup implements UseCase<AjoGroupEntity, CreateThriftParams> {
  final AjoRepository repository;

  CreateThriftGroup(this.repository);

  @override
  Future<Either<Failure, AjoGroupEntity>> call(CreateThriftParams params) async {
    return await repository.createThriftGroup(
      name: params.name,
      frequency: params.frequency,
      autoDebitDay: params.autoDebitDay,
      fixedAmount: params.fixedAmount,
      adminUserId: params.adminUserId,
      adminName: params.adminName,
      invitedPhoneNumbers: params.invitedPhoneNumbers,
    );
  }
}
