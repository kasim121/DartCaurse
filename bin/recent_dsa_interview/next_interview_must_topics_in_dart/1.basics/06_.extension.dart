// ============================================================
// DART EXTENSIONS
// ============================================================
//
// Definition:
//
// "An extension allows us to add new functionality to an existing
// type without modifying the original type."
//
// Important:
// Extension adds new functionality.
// It does NOT modify or override the original members.
//
// ============================================================


// ============================================================
// 1. CLASS
// ============================================================

class User {
  final String name;

  User(this.name);
}

extension UserExtension on User {
  String get displayName => "User: $name";
}


// ============================================================
// 2. STRING
// ============================================================

extension StringExtension on String {
  bool get isEmail => contains('@');

  String get firstLetter => isEmpty ? '' : this[0];
}

// extension StringExtension on String{
//   String get toUpperCase {
//     return this[0].toUpperCase() + substring(1);
//   }
// }
// ============================================================
// 3. INT
// ============================================================

extension IntExtension on int {
  bool get isEvenNumber => this % 2 == 0;

  int get square => this * this;
}


// ============================================================
// 4. DOUBLE
// ============================================================

extension DoubleExtension on double {
  double get doubleValue => this * 2;
}


// ============================================================
// 5. NUM
// ============================================================

extension NumExtension on num {
  bool get isPositiveNumber => this > 0;
}


// ============================================================
// 6. LIST
// ============================================================

extension ListExtension<T> on List<T> {
  bool get hasData => isNotEmpty;

  int get itemCount => length;
}


// ============================================================
// 7. SET
// ============================================================

extension SetExtension<T> on Set<T> {
  int get itemCount => length;

  bool get hasData => isNotEmpty;
}


// ============================================================
// 8. MAP
// ============================================================

extension MapExtension<K, V> on Map<K, V> {
  bool get hasData => isNotEmpty;

  int get itemCount => length;
}


// ============================================================
// 9. ITERABLE
// ============================================================

extension IterableExtension<T> on Iterable<T> {
  int get itemCount => length;
}


// ============================================================
// 10. NULLABLE TYPE
// ============================================================

extension NullableStringExtension on String? {
  bool get isNullOrEmpty => this == null || this!.isEmpty;
}


// ============================================================
// 11. ENUM
// ============================================================

enum Status {
  loading,
  success,
  error,
}

extension StatusExtension on Status {
  bool get isSuccess => this == Status.success;

  String get message {
    switch (this) {
      case Status.loading:
        return "Loading";
      case Status.success:
        return "Success";
      case Status.error:
        return "Error";
    }
  }
}


// ============================================================
// MAIN
// ============================================================

void main() {

  // ----------------------------------------------------------
  // 1. CLASS
  // ----------------------------------------------------------

  final user = User("Kasim");

  print(user.displayName);

  // Output:
  // User: Kasim


  // ----------------------------------------------------------
  // 2. STRING
  // ----------------------------------------------------------

  final email = "kasim@gmail.com";

  print(email.isEmail);
  // Output:
  // true

  print(email.firstLetter);
  // Output:
  // k


  // ----------------------------------------------------------
  // 3. INT
  // ----------------------------------------------------------

  final number = 10;

  print(number.isEvenNumber);
  // Output:
  // true

  print(number.square);
  // Output:
  // 100


  // ----------------------------------------------------------
  // 4. DOUBLE
  // ----------------------------------------------------------

  final price = 10.5;

  print(price.doubleValue);
  // Output:
  // 21.0


  // ----------------------------------------------------------
  // 5. NUM
  // ----------------------------------------------------------

  final value = 20;

  print(value.isPositiveNumber);
  // Output:
  // true


  // ----------------------------------------------------------
  // 6. LIST
  // ----------------------------------------------------------

  final numbers = [10, 20, 30];

  print(numbers.hasData);
  // Output:
  // true

  print(numbers.itemCount);
  // Output:
  // 3


  // ----------------------------------------------------------
  // 7. SET
  // ----------------------------------------------------------

  final names = {"Kasim", "Ali"};

  print(names.hasData);
  // Output:
  // true

  print(names.itemCount);
  // Output:
  // 2


  // ----------------------------------------------------------
  // 8. MAP
  // ----------------------------------------------------------

  final userData = {
    "name": "Kasim",
    "age": 30,
  };

  print(userData.hasData);
  // Output:
  // true

  print(userData.itemCount);
  // Output:
  // 2


  // ----------------------------------------------------------
  // 9. ITERABLE
  // ----------------------------------------------------------

  final iterable = [10, 20, 30];

  print(iterable.itemCount);
  // Output:
  // 3


  // ----------------------------------------------------------
  // 10. NULLABLE TYPE
  // ----------------------------------------------------------

  String? name;

  print(name.isNullOrEmpty);
  // Output:
  // true

  name = "Kasim";

  print(name.isNullOrEmpty);
  // Output:
  // false


  // ----------------------------------------------------------
  // 11. ENUM
  // ----------------------------------------------------------

  final status = Status.success;

  print(status.isSuccess);
  // Output:
  // true

  print(status.message);
  // Output:
  // Success
}


// ============================================================
// INTERVIEW SUMMARY
// ============================================================
//
// "An extension allows us to add new functionality to an
// existing type without modifying the original type.
//
// We can use extensions with classes, String, numbers,
// collections, enums, nullable types and other Dart types.
//
// Extensions are useful for keeping reusable helper logic
// close to the type it belongs to.
//
// They cannot override or replace existing members of
// the original type."
//
// ============================================================
//
// EASY MEMORY:
//
// Extension
//     ↓
// Existing Type
//     ↓
// Add New Functionality
//     ↓
// No Modification of Original Type
//
// ============================================================
