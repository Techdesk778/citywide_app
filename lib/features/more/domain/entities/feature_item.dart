import 'package:equatable/equatable.dart';

enum FeatureCategory { banking, cards, savingsAndPools, escrow, kycAndIdentity, lifestyleAndUtility }

class FeatureItemEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String iconName;
  final String routePath;
  final FeatureCategory category;

  const FeatureItemEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
    required this.routePath,
    required this.category,
  });

  @override
  List<Object?> get props => [id, title, description, iconName, routePath, category];
}
