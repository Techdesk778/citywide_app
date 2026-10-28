import '../../domain/entities/home_banner.dart';

class HomeBannerModel extends HomeBanner {
  const HomeBannerModel({
    required super.bannerId,
    required super.title,
    required super.imageUrl,
    super.actionUrl,
  });

  factory HomeBannerModel.fromJson(Map<String, dynamic> json) {
    return HomeBannerModel(
      bannerId: json['id'] as String,
      title: json['title'] as String,
      imageUrl: json['imageUrl'] as String,
      actionUrl: json['actionUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': bannerId,
      'title': title,
      'imageUrl': imageUrl,
      'actionUrl': actionUrl,
    };
  }
}
