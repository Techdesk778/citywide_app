import 'package:citywide_dev/core/network/dio_client.dart';
import '../models/feature_item_model.dart';
import '../../domain/entities/feature_item.dart';
import 'more_remote_data_source.dart';

class MoreRemoteDataSourceImpl implements MoreRemoteDataSource {
  final DioClient dioClient;

  MoreRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<FeatureItemModel>> getMoreFeatures() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return const [
      FeatureItemModel(
        id: 'feat_transfers',
        title: 'Send Money / Transfers',
        description: 'Instant Citywide & Interbank Transfers',
        iconName: 'transfer_within_a_station_outlined',
        routePath: '/transfers',
        category: FeatureCategory.banking,
      ),
      FeatureItemModel(
        id: 'feat_transactions',
        title: 'Transaction Statements',
        description: 'View receipt history & account logs',
        iconName: 'receipt_long',
        routePath: '/transactions',
        category: FeatureCategory.banking,
      ),
      FeatureItemModel(
        id: 'feat_cards',
        title: 'Virtual & Credit Cards',
        description: 'Manage physical & virtual cards',
        iconName: 'credit_card',
        routePath: '/cards',
        category: FeatureCategory.cards,
      ),
      FeatureItemModel(
        id: 'feat_credit_history',
        title: 'Credit Health & Limits',
        description: 'Check Mono credit score & limits',
        iconName: 'assessment_outlined',
        routePath: '/credit-history',
        category: FeatureCategory.cards,
      ),
      FeatureItemModel(
        id: 'feat_ajo',
        title: 'Ajo Contribution Pool',
        description: 'Thrift sequential payouts & Cooperative savings',
        iconName: 'groups_rounded',
        routePath: '/ajo',
        category: FeatureCategory.savingsAndPools,
      ),
      FeatureItemModel(
        id: 'feat_escrow_local',
        title: 'Local Escrow (₦100 Fee)',
        description: 'Secure goods, logistics & service payments',
        iconName: 'security_rounded',
        routePath: '/escrow/local',
        category: FeatureCategory.escrow,
      ),
      FeatureItemModel(
        id: 'feat_escrow_intl',
        title: 'International Escrow (\$2 Fee)',
        description: 'Cross-border shipment & foreign trade escrow',
        iconName: 'public_rounded',
        routePath: '/escrow/international',
        category: FeatureCategory.escrow,
      ),
      FeatureItemModel(
        id: 'feat_kyc',
        title: 'KYC & Identity Portal',
        description: 'BVN, NIN, Liveness Selfie & Address Proof',
        iconName: 'verified_user_rounded',
        routePath: '/kyc',
        category: FeatureCategory.kycAndIdentity,
      ),
      FeatureItemModel(
        id: 'feat_airtime',
        title: 'Airtime & Data',
        description: 'Topup MTN, Airtel, Glo, 9mobile',
        iconName: 'phone_android',
        routePath: '/home',
        category: FeatureCategory.lifestyleAndUtility,
      ),
      FeatureItemModel(
        id: 'feat_profile',
        title: 'Profile & Security',
        description: 'Manage biometrics and account security',
        iconName: 'person_outline_rounded',
        routePath: '/profile',
        category: FeatureCategory.lifestyleAndUtility,
      ),
    ];
  }
}
