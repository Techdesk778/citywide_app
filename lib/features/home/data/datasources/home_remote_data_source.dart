import '../models/home_banner_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<HomeBannerModel>> getHomeBanners();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  @override
  Future<List<HomeBannerModel>> getHomeBanners() async {
    // Simulated network delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    return [
      const HomeBannerModel(
        bannerId: '1',
        title: 'Unlock Your Financial Potential',
        imageUrl: 'https://example.com/banner1.jpg',
      ),
      const HomeBannerModel(
        bannerId: '2',
        title: 'New: Instant Transfers available now!',
        imageUrl: 'https://example.com/banner2.jpg',
      ),
    ];
  }
}
