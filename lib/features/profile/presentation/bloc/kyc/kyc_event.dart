import 'package:equatable/equatable.dart';

abstract class KYCEvent extends Equatable {
  const KYCEvent();
  @override
  List<Object?> get props => [];
}

class FetchKYCStatusEvent extends KYCEvent {}

class SubmitKYCDocumentEvent extends KYCEvent {
  final String type;
  final String path;
  const SubmitKYCDocumentEvent({required this.type, required this.path});
  @override
  List<Object?> get props => [type, path];
}
