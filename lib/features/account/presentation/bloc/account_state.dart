import 'package:equatable/equatable.dart';
import '../../domain/entities/account_entity.dart';

abstract class AccountState extends Equatable {
  const AccountState();

  @override
  List<Object?> get props => [];
}

class AccountInitialState extends AccountState {}

class AccountLoadingState extends AccountState {}

class AccountLoadedState extends AccountState {
  final AccountEntity account;
  final bool isBalanceVisible;

  const AccountLoadedState({
    required this.account,
    this.isBalanceVisible = true,
  });

  AccountLoadedState copyWith({
    AccountEntity? account,
    bool? isBalanceVisible,
  }) {
    return AccountLoadedState(
      account: account ?? this.account,
      isBalanceVisible: isBalanceVisible ?? this.isBalanceVisible,
    );
  }

  @override
  List<Object?> get props => [account, isBalanceVisible];
}

class AccountErrorState extends AccountState {
  final String message;

  const AccountErrorState(this.message);

  @override
  List<Object?> get props => [message];
}