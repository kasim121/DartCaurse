extension type UserId(String value) {
  String get displayValue => 'User ID: $value';

  bool isValid() => value.isNotEmpty;
}

void main() {
  UserId userId = UserId('123');

  print(userId.value);
  print(userId.displayValue);
  print(userId.isValid());
}