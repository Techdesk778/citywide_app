import 'package:equatable/equatable.dart';
import '../../domain/entities/ajo_group.dart';
import '../../domain/entities/cooperative_member.dart';
import '../../domain/entities/thrift_member.dart';

enum AjoStatus { initial, loading, loaded, failure }

class AjoState extends Equatable {
  final AjoStatus status;
  final List<AjoGroupEntity> userGroups;
  final List<ThriftMemberEntity> thriftMembers;
  final List<CooperativeMemberEntity> coopMembers;
  final AjoGroupEntity? selectedGroup;
  final String? errorMessage;
  final String? successMessage;

  const AjoState({
    this.status = AjoStatus.initial,
    this.userGroups = const [],
    this.thriftMembers = const [],
    this.coopMembers = const [],
    this.selectedGroup,
    this.errorMessage,
    this.successMessage,
  });

  AjoState copyWith({
    AjoStatus? status,
    List<AjoGroupEntity>? userGroups,
    List<ThriftMemberEntity>? thriftMembers,
    List<CooperativeMemberEntity>? coopMembers,
    AjoGroupEntity? selectedGroup,
    String? errorMessage,
    String? successMessage,
  }) {
    return AjoState(
      status: status ?? this.status,
      userGroups: userGroups ?? this.userGroups,
      thriftMembers: thriftMembers ?? this.thriftMembers,
      coopMembers: coopMembers ?? this.coopMembers,
      selectedGroup: selectedGroup ?? this.selectedGroup,
      errorMessage: errorMessage ?? this.errorMessage,
      successMessage: successMessage ?? this.successMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        userGroups,
        thriftMembers,
        coopMembers,
        selectedGroup,
        errorMessage,
        successMessage,
      ];
}
