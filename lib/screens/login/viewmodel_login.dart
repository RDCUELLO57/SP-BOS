import 'package:flutter/foundation.dart';

class LoginViewModel extends ChangeNotifier {
  LoginViewModel() {
    _validateEmail(_email);
  }
  String _email = '';
  String _password = '';
  bool _isPasswordVisible = false;
  EmailError? _emailErrorText;

  // Regex for basic email validation
  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  String get email => _email;
  String get password => _password;
  bool get isPasswordVisible => _isPasswordVisible;
  EmailError? get emailErrorText => _emailErrorText;

  // Derived state for validation and button enablement
  bool get isEmailValid => _emailErrorText == null && _email.isNotEmpty;
  bool get isPasswordValid => _password.isNotEmpty;
  bool get isLoginButtonEnabled => isEmailValid && isPasswordValid;

  /// Updates the email field and triggers validation.
  void setEmail(String value) {
    if (_email == value) return;
    _email = value;
    _validateEmail(value);
    notifyListeners();
  }

  /// Updates the password field.
  void setPassword(String value) {
    if (_password == value) return;
    _password = value;
    notifyListeners();
  }

  /// Toggles the visibility of the password field.
  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  /// Internal method to validate the email format.
  void _validateEmail(String email) {
    if (email.isEmpty) {
      _emailErrorText = EmailError.emailEmpty;
    } else if (!_emailRegex.hasMatch(email)) {
      _emailErrorText = EmailError.emailNotValid;
    } else {
      _emailErrorText = null;
    }
  }
}

enum EmailError {
  emailEmpty,
  emailNotValid,
}
