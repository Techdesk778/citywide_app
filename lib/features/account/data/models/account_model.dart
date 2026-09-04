import '../../domain/entities/account_entity.dart';

class AccountModel extends AccountEntity {
  const AccountModel({
    required super.accountId,
    required super.accountNumber,
    required super.accountName,
    required super.bankCode,
    required super.bankName,
    required super.balance,
    required super.currency,
    required super.status,
    required super.tierLevel,
    required super.isRestricted
  });

  factory AccountModel.fromJson(Map<String, dynamic> json) {
    // Parse balance safely whether backend sends kobo (int) or Naira (double/num)
    final rawBalance = json['balance_in_kobo'] ?? json['balance'];
    final int kobo;
    if (rawBalance is int) {
      kobo = rawBalance;
    } else if (rawBalance is double) {
      kobo = (rawBalance * 100).round();
    } else if (rawBalance is String) {
      kobo = (double.parse(rawBalance) * 100).round();
    } else {
      kobo = 0;
    }

    return AccountModel(
      accountId: json['account_id']?.toString() ?? '',
      accountNumber: json['account_number']?.toString() ?? '',
      accountName: json['account_name']?.toString() ?? '',
      bankCode: json['bank_code']?.toString() ?? '000',
      bankName: json['bank_name']?.toString() ?? 'N/A',
      balance: kobo,
      currency: json['currency']?.toString() ?? 'NGN',
      status: json['status']?.toString() ?? 'Active',
      tierLevel: json['tier_level']?.toString() ?? 'Tier 1',
      isRestricted: json['is_restricted'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'account_id': accountId,
      'account_number': accountNumber,
      'account_name': accountName,
      'bank_code': bankCode,
      'bank_name': bankName,
      'balance_in_kobo': balance,
      'currency': currency,
      'tier_level': tierLevel,
      'status': status,
      'is_restricted': isRestricted,
    };
  }
}