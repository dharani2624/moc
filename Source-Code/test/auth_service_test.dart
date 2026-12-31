import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:urbania/services/auth_service.dart';

void main() {
  late AuthService auth;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    auth = AuthService();
  });

  test('register, login, profile update, reset password, and signOut flow',
      () async {
    final reg = await auth.register(
      name: 'Ada Citizen',
      email: 'ada@example.com',
      mobile: '9876543210',
      password: 'Password1',
    );
    expect(reg.success, isTrue);

    final dup = await auth.register(
      name: 'Ada Duplicate',
      email: 'ada@example.com',
      mobile: '9876543210',
      password: 'Password1',
    );
    expect(dup.success, isFalse);

    final updated = await auth.updateProfile(
      name: 'Ada Lovelace',
      mobile: '9876543211',
    );
    expect(updated.success, isTrue);
    expect(updated.user?.name, 'Ada Lovelace');

    await auth.signOut();
    expect(await auth.getCurrentUser(), isNull);

    final badLogin = await auth.login(
      email: 'ada@example.com',
      password: 'WrongPassword1',
    );
    expect(badLogin.success, isFalse);

    final reset = await auth.resetPassword(
      email: 'ada@example.com',
      newPassword: 'NewPassword2',
    );
    expect(reset.success, isTrue);

    final goodLogin = await auth.login(
      email: 'ada@example.com',
      password: 'NewPassword2',
    );
    expect(goodLogin.success, isTrue);
  });
}
