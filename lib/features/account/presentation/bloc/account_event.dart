import 'package:equatable/equatable.dart';

abstract class AccountEvent extends Equatable {
  const AccountEvent();

  @override
  List<Object?> get props => [];
}

class FetchAccountDetailsEvent extends AccountEvent {
  final String? accountId;
  final bool forceRefresh;

  const FetchAccountDetailsEvent({this.accountId, this.forceRefresh = false});

  @override
  List<Object?> get props => [accountId, forceRefresh];
}

class ToggleBalanceVisibilityEvent extends AccountEvent {}