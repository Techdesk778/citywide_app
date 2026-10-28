import 'package:equatable/equatable.dart';
import '../../domain/entities/feature_item.dart';

enum MoreStatus { initial, loading, loaded, failure }

class MoreState extends Equatable {
  final MoreStatus status;
  final List<FeatureItemEntity> features;
  final String? errorMessage;

  const MoreState({
    this.status = MoreStatus.initial,
    this.features = const [],
    this.errorMessage,
  });

  MoreState copyWith({
    MoreStatus? status,
    List<FeatureItemEntity>? features,
    String? errorMessage,
  }) {
    return MoreState(
      status: status ?? this.status,
      features: features ?? this.features,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, features, errorMessage];
}
