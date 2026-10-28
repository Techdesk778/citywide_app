import 'package:citywide_dev/core/network/dio_client.dart';
import '../models/escrow_transaction_model.dart';
import '../../domain/entities/escrow_transaction.dart';
import 'escrow_remote_data_source.dart';

class EscrowRemoteDataSourceImpl implements EscrowRemoteDataSource {
  final DioClient dioClient;

  EscrowRemoteDataSourceImpl({required this.dioClient});

  final List<EscrowTransactionModel> _escrows = [
    EscrowTransactionModel(
      id: 'esc_loc_001',
      title: 'Shoe Product Delivery',
      type: EscrowType.local,
      amount: 10000.0,
      escrowFee: 100.0,
      currency: 'NGN',
      recipientName: 'Peter Okon',
      recipientBankOrEmail: 'GTBank • 0123456789',
      categoryOrProduct: 'Goods & Footwear',
      deliveryDuration: 'Monday (2 Days)',
      status: EscrowStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    EscrowTransactionModel(
      id: 'esc_intl_002',
      title: 'Electronics Import Shipment',
      type: EscrowType.international,
      amount: 1200.0,
      escrowFee: 2.0,
      currency: 'USD',
      recipientName: 'Shenzhen Tech Supplier Ltd',
      recipientBankOrEmail: 'supplier@shenzhen.cn',
      categoryOrProduct: 'Electronics (50 units)',
      deliveryDuration: '14 Days Cargo',
      status: EscrowStatus.accepted,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];

  @override
  Future<List<EscrowTransactionModel>> getActiveEscrows(String userId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _escrows;
  }

  @override
  Future<EscrowTransactionModel> initiateLocalEscrow({
    required String category,
    required double amount,
    required String recipientAccountNumber,
    required String bankCode,
    required String reason,
    required String recipientContact,
    required String deliveryDuration,
    required String initiatorUserId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final newEscrow = EscrowTransactionModel(
      id: 'esc_loc_${DateTime.now().millisecondsSinceEpoch}',
      title: '$category Escrow ($reason)',
      type: EscrowType.local,
      amount: amount,
      escrowFee: 100.0,
      currency: 'NGN',
      recipientName: 'Verified Recipient',
      recipientBankOrEmail: '$bankCode • $recipientAccountNumber',
      categoryOrProduct: category,
      deliveryDuration: deliveryDuration,
      status: EscrowStatus.pending,
      createdAt: DateTime.now(),
    );
    _escrows.add(newEscrow);
    return newEscrow;
  }

  @override
  Future<EscrowTransactionModel> initiateInternationalEscrow({
    required String productType,
    required int shipmentQuantity,
    required String originCountry,
    required String destinationCountry,
    required double amount,
    required String currency,
    required String logisticsMethod,
    required String recipientEmail,
    required String initiatorUserId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final newEscrow = EscrowTransactionModel(
      id: 'esc_intl_${DateTime.now().millisecondsSinceEpoch}',
      title: '$productType ($shipmentQuantity units) [$originCountry -> $destinationCountry]',
      type: EscrowType.international,
      amount: amount,
      escrowFee: 2.0,
      currency: currency,
      recipientName: recipientEmail.split('@').first,
      recipientBankOrEmail: recipientEmail,
      categoryOrProduct: '$productType ($shipmentQuantity units)',
      deliveryDuration: '$logisticsMethod Shipment',
      status: EscrowStatus.pending,
      createdAt: DateTime.now(),
    );
    _escrows.add(newEscrow);
    return newEscrow;
  }

  @override
  Future<bool> acceptEscrow(String escrowId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return true;
  }

  @override
  Future<bool> confirmEscrowDelivery(String escrowId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return true;
  }

  @override
  Future<bool> fileEscrowDispute(String escrowId, String reason) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return true;
  }
}
