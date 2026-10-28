import '../../domain/entities/feature_item.dart';

class FeatureItemModel extends FeatureItemEntity {
  const FeatureItemModel({
    required super.id,
    required super.title,
    required super.description,
    required super.iconName,
    required super.routePath,
    required super.category,
  });

  factory FeatureItemModel.fromJson(Map<String, dynamic> json) {
    return FeatureItemModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      iconName: json['icon_name'] as String? ?? '',
      routePath: json['route_path'] as String? ?? '/',
      category: _parseCategory(json['category'] as String?),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'icon_name': iconName,
      'route_path': routePath,
      'category': category.name,
    };
  }

  static FeatureCategory _parseCategory(String? cat) {
    switch (cat?.toLowerCase()) {
      case 'cards':
        return FeatureCategory.cards;
      case 'savings_and_pools':
      case 'savingsandpools':
        return FeatureCategory.savingsAndPools;
      case 'escrow':
        return FeatureCategory.escrow;
      case 'kyc_and_identity':
      case 'kycandidentity':
        return FeatureCategory.kycAndIdentity;
      case 'lifestyle_and_utility':
      case 'lifestyleandutility':
        return FeatureCategory.lifestyleAndUtility;
      default:
        return FeatureCategory.banking;
    }
  }
}
