import 'package:citywide_dev/core/security/security_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late SecurityService securityService;

  setUp(() {
    securityService = SecurityService();
  });

  group('SecurityService', () {
    test('isDeviceSecure should return true on non-mobile platforms', () async {
      // Since tests run on desktop/host, it should return true due to the platform check
      final result = await securityService.isDeviceSecure();
      expect(result, true);
    });
  });
}
