import 'package:citywide_dev/features/account/data/datasources/account_remote_data_source.dart';
import 'package:citywide_dev/features/account/data/models/account_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AccountRemoteDataSourceImpl dataSource;

  setUp(() {
    dataSource = AccountRemoteDataSourceImpl();
  });

  group('fetchAccountDetails', () {
    test('should return AccountModel when the call is successful', () async {
      final result = await dataSource.fetchAccountDetails(accountId: 'test_id');

      expect(result, isA<AccountModel>());
      expect(result.accountId, 'acc_88492019');
    });
  });
}
