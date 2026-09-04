
import 'package:equatable/equatable.dart';

class AccountEntity extends Equatable {
  final String accountId;
  final String accountNumber;
  final String accountName;
  final String bankCode;
  final String bankName;
  final int balance;
  final String currency;
  final String tierLevel;
  final String status;
  final bool isRestricted;

  const AccountEntity({
   required this.accountId,
    required this.accountNumber,
    required this.accountName,
    required this.bankCode,
    required this.bankName,
    required this.balance,
    required this.currency,
    required this.tierLevel,
    required this.status,
    required this.isRestricted,
  });

  double get balanceInNaira => balance / 100.0;

  @override
  List<Object?> get props => [
    accountId,
    accountNumber,
    accountName,
    bankCode,
    bankName,
    balance,
    currency,
    tierLevel,
    status,
    isRestricted,
  ];
}
