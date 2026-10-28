import 'package:equatable/equatable.dart';

enum DocumentType { driversLicense, internationalPassport, nationalId, votersCard, utilityBill }

class VerificationDocument extends Equatable {
  final String id;
  final DocumentType type;
  final String documentNumber;
  final String fileUrl;
  final String status;
  final DateTime? expiryDate;

  const VerificationDocument({
    required this.id,
    required this.type,
    required this.documentNumber,
    required this.fileUrl,
    required this.status,
    this.expiryDate,
  });

  @override
  List<Object?> get props => [id, type, documentNumber, fileUrl, status, expiryDate];
}
