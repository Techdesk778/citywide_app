import 'package:citywide_dev/features/home/data/models/home_banner_model.dart';
import 'package:citywide_dev/features/home/domain/entities/home_banner.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const tHomeBannerModel = HomeBannerModel(
    bannerId: '1',
    title: 'Test Title',
    imageUrl: 'https://example.com/image.jpg',
    actionUrl: 'https://example.com/action',
  );

  group('HomeBannerModel', () {
    test('should be a subclass of HomeBanner entity', () {
      expect(tHomeBannerModel, isA<HomeBanner>());
    });

    test('fromJson should return a valid model when all fields are present', () {
      final Map<String, dynamic> jsonMap = {
        'id': '1',
        'title': 'Test Title',
        'imageUrl': 'https://example.com/image.jpg',
        'actionUrl': 'https://example.com/action',
      };

      final result = HomeBannerModel.fromJson(jsonMap);

      expect(result, tHomeBannerModel);
    });

    test('toJson should return a JSON map containing the proper data', () {
      final result = tHomeBannerModel.toJson();

      final expectedMap = {
        'id': '1',
        'title': 'Test Title',
        'imageUrl': 'https://example.com/image.jpg',
        'actionUrl': 'https://example.com/action',
      };

      expect(result, expectedMap);
    });
  });
}
