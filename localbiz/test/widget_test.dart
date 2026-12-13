import 'package:flutter_test/flutter_test.dart';
import 'package:localbiz/core/utils/validators.dart';
import 'package:localbiz/models/user_profile.dart';

void main() {
  test('UserRole parses customer and vendor roles', () {
    expect(UserRole.fromString('vendor'), UserRole.vendor);
    expect(UserRole.fromString('customer'), UserRole.customer);
    expect(UserRole.fromString(null), UserRole.customer);
  });

  test('AppValidators validates email and password', () {
    expect(AppValidators.email('user@example.com'), isNull);
    expect(AppValidators.email('bad-email'), isNotNull);
    expect(AppValidators.password('123456'), isNull);
    expect(AppValidators.password('123'), isNotNull);
    expect(AppValidators.confirmPassword('123456', '123456'), isNull);
    expect(AppValidators.confirmPassword('123456', '654321'), isNotNull);
  });
}
