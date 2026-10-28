import '../../domain/entities/verification_document.dart';

class DocumentUploadModel extends VerificationDocument {
  const DocumentUploadModel({
    required super.id,
    required super.type,
    required super.documentNumber,
    required super.fileUrl,
    required super.status,
    super.expiryDate,
  });

  factory DocumentUploadModel.fromJson(Map<String, dynamic> json) {
    return DocumentUploadModel(
      id: json['id'] as String? ?? '',
      type: _parseDocumentType(json['type'] as String?),
      documentNumber: json['document_number'] as String? ?? '',
      fileUrl: json['file_url'] as String? ?? '',
      status: json['status'] as String? ?? 'pending',
      expiryDate: json['expiry_date'] != null ? DateTime.tryParse(json['expiry_date'] as String) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'document_number': documentNumber,
      'file_url': fileUrl,
      'status': status,
      'expiry_date': expiryDate?.toIso8601String(),
    };
  }

  static DocumentType _parseDocumentType(String? typeStr) {
    switch (typeStr?.toLowerCase()) {
      case 'driverslicense':
      case 'drivers_license':
        return DocumentType.driversLicense;
      case 'internationalpassport':
      case 'international_passport':
        return DocumentType.internationalPassport;
      case 'voterscard':
      case 'voters_card':
        return DocumentType.votersCard;
      case 'utilitybill':
      case 'utility_bill':
        return DocumentType.utilityBill;
      default:
        return DocumentType.nationalId;
    }
  }
}
