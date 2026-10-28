import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/feature_item.dart';
import '../bloc/more_bloc.dart';
import '../bloc/more_event.dart';
import '../bloc/more_state.dart';
import '../widgets/feature_category_grid.dart';

class MoreFeaturesPage extends StatefulWidget {
  const MoreFeaturesPage({super.key});

  @override
  State<MoreFeaturesPage> createState() => _MoreFeaturesPageState();
}

class _MoreFeaturesPageState extends State<MoreFeaturesPage> {
  @override
  void initState() {
    super.initState();
    context.read<MoreBloc>().add(FetchMoreFeaturesEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceCard,
        title: const Text('All Features Portal', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocBuilder<MoreBloc, MoreState>(
        builder: (context, state) {
          if (state.status == MoreStatus.loading) {
            return const Center(child: CircularProgressIndicator(color: AppColors.accentBlue));
          }

          final banking = state.features.where((f) => f.category == FeatureCategory.banking).toList();
          final cards = state.features.where((f) => f.category == FeatureCategory.cards).toList();
          final savings = state.features.where((f) => f.category == FeatureCategory.savingsAndPools).toList();
          final escrow = state.features.where((f) => f.category == FeatureCategory.escrow).toList();
          final kyc = state.features.where((f) => f.category == FeatureCategory.kycAndIdentity).toList();
          final lifestyle = state.features.where((f) => f.category == FeatureCategory.lifestyleAndUtility).toList();

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FeatureCategoryGrid(categoryTitle: 'Banking & Transfers', items: banking),
                  FeatureCategoryGrid(categoryTitle: 'Cards & Credit Limits', items: cards),
                  FeatureCategoryGrid(categoryTitle: 'Ajo Savings & Contribution Pools', items: savings),
                  FeatureCategoryGrid(categoryTitle: 'Escrow Services (Local & Intl)', items: escrow),
                  FeatureCategoryGrid(categoryTitle: 'KYC & Verification', items: kyc),
                  FeatureCategoryGrid(categoryTitle: 'Lifestyle & Utilities', items: lifestyle),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
