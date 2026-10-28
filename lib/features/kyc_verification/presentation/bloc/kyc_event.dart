import 'package:equatable/equatable.dart';
import '../../domain/entities/verification_document.dart';

abstract class KYCEvent extends Equatable {
  const KYCEvent();

  @override
  List<Object?> get props => [];
}

class FetchKYCStatusEvent extends KYCEvent {}

class SubmitBvnNinEvent extends KYCEvent {
  final String bvn;
  final String? nin;

  const SubmitBvnNinEvent({required this.bvn, this.nin});

  @override
  List<Object?> get props => [bvn, nin];
}

class ProcessLivenessCheckEvent extends KYCEvent {
  final String imagePath;

  const ProcessLivenessCheckEvent({required this.imagePath});

  @override
  List<Object?> get props => [imagePath];
}

class UploadGovernmentIdEvent extends KYCEvent {
  final DocumentType documentType;
  final String documentNumber;
  final String filePath;
  final DateTime? expiryDate;

  const UploadGovernmentIdEvent({
    required this.documentType,
    required this.documentNumber,
    required this.filePath,
    this.expiryDate,
  });

  @override
  List<Object?> get props => [documentType, documentNumber, filePath, expiryDate];
}

class SubmitAddressVerificationEvent extends KYCEvent {
  final String street;
  final String city;
  final String state;
  final String utilityBillPath;

  const SubmitAddressVerificationEvent({
    required this.street,
    required this.city,
    required this.state,
    required this.utilityBillPath,
  });

  @override
  List<Object?> get props => [street, city, state, utilityBillPath];
}
