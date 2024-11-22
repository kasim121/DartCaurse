abstract class InputValidator {
  String? validate(String input);
}

class EmailValidator extends InputValidator {
  @override
  String? validate(String input) {
    return input.contains('@') ? null : 'Invalid email address';
  }
}

class PasswordValidator extends InputValidator {
  @override
  String? validate(String input) {
    return input.length >= 6 ? null : 'Password must be at least 6 characters';
  }
}

void main() {
  final emailValidator = EmailValidator();
  final passwordValidator = PasswordValidator();

  print(emailValidator.validate("example.com")); // Invalid email address
  print(passwordValidator
      .validate("123")); // Password must be at least 6 characters
}
