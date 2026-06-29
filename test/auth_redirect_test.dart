import 'package:flutter_test/flutter_test.dart';
import 'package:vacunacion_app/main.dart';

void main() {
  group('first-login password change redirect', () {
    test('redirects to change password while first login is pending', () {
      expect(
        shouldRedirectToPasswordChange(
          isLoggedIn: true,
          primerLogin: true,
          isChangingPassword: false,
          isLoggingIn: false,
          isForgotPassword: false,
        ),
        isTrue,
      );
    });

    test('does not redirect after the password has been changed', () {
      expect(
        shouldRedirectToPasswordChange(
          isLoggedIn: true,
          primerLogin: false,
          isChangingPassword: false,
          isLoggingIn: false,
          isForgotPassword: false,
        ),
        isFalse,
      );
    });
  });
}
