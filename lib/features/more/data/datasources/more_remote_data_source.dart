import '../models/feature_item_model.dart';

abstract class MoreRemoteDataSource {
  Future<List<FeatureItemModel>> getMoreFeatures();
}
