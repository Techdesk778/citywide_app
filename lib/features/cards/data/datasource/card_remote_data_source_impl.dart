import '../models/virtual_card_model.dart';
import '../../domain/entities/card_entity.dart';
import 'card_remote_data_source.dart';

class CardRemoteDataSourceImpl implements CardRemoteDataSource {
  @override
  Future<List<dynamic>> fetchCards() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return [
      {
        'cardId': 'v_card_101',
        'cardType': 'virtual',
        'cardholderName': 'John Obot',
        'maskedPan': '•••• •••• •••• 4242',
        'expiryDate': '12/28',
        'brand': 'visa',
        'isFrozen': false,
        'status': 'active',
        'spendingLimit': 5000.0,
        'currentSpent': 450.0,
        'currency': 'usd',
      },
      {
        'cardId': 'c_card_202',
        'cardType': 'credit',
        'cardholderName': 'John Obot',
        'maskedPan': '•••• •••• •••• 8812',
        'expiryDate': '09/27',
        'brand': 'mastercard',
        'isFrozen': false,
        'status': 'active',
        'creditLimit': 10000.0,
        'currentBalance': 2400.0,
        'interestRate': 18.5,
        'dueDate': '2026-09-25T00:00:00.000Z',
      },
    ];
  }

  @override
  Future<Map<String, String>> fetchSensitiveCardDetails(String cardId, String pin) async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (pin != '1234') {
      throw Exception('Invalid PIN entered.');
    }
    return {
      'pan': '4242 1111 2222 4242',
      'cvv': '888',
    };
  }

  @override
  Future<void> setFreezeState(String cardId, bool isFrozen) async {
    await Future.delayed(const Duration(milliseconds: 400));
  }

  @override
  Future<VirtualCardModel> createVirtualCard(double limit, String currency) async {
    await Future.delayed(const Duration(milliseconds: 900));
    return VirtualCardModel(
      cardId: 'v_card_${DateTime.now().millisecondsSinceEpoch}',
      cardholderName: 'John Obot',
      maskedPan: '•••• •••• •••• 9900',
      expiryDate: '10/29',
      brand: CardBrand.visa,
      isFrozen: false,
      status: CardStatus.active,
      spendingLimit: limit,
      currentSpent: 0.0,
      currency: CardCurrency.values.byName(currency.toLowerCase()),
    );
  }
}
