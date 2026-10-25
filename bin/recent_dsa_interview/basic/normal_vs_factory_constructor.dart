/*
========================================================
             FACTORY CONSTRUCTOR IN DART
========================================================

DEFINITION:
A factory constructor controls which object is returned.
It can return a new object, an existing object, or an
instance of a subtype.

========================================================
EXAMPLE 1: BASIC FACTORY CONSTRUCTOR
========================================================
*/

class User {
  final String name;

  User._(this.name);

  factory User(String name) {
    return User._(name);
  }
}

// Usage:
// final user = User('Kasim');

// ======================================================
// EXAMPLE 2: JSON PARSING
// ======================================================

class Employee {
  final String name;
  final int age;

  Employee({required this.name, required this.age});

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(name: json['name'] as String, age: json['age'] as int);
  }
}

// Usage:
// final employee = Employee.fromJson({
//   'name': 'Kasim',
//   'age': 30,
// });

// ======================================================
// EXAMPLE 3: SINGLETON
// ======================================================

class UserData {
  UserData._();
  static final UserData _instance = UserData._();

  factory UserData() {
    return _instance;
  }
}

// Usage:
// final config1 = AppConfig();
// final config2 = AppConfig();
// print(identical(config1, config2)); // true

// ======================================================
// EXAMPLE 4: CACHING OBJECTS
// ======================================================

class Product {
  final String id;

  Product._(this.id);

  static final Map<String, Product> _cache = {};

  factory Product(String id) {
    return _cache.putIfAbsent(id, () => Product._(id));
  }
}

// Usage:
// final product1 = Product('P101');
// final product2 = Product('P101');
// print(identical(product1, product2)); // true

// ======================================================
// EXAMPLE 5: VALIDATION
// ======================================================

class Age {
  final int value;

  Age._(this.value);

  factory Age(int value) {
    if (value < 0 || value > 150) {
      throw ArgumentError('Invalid age');
    }

    return Age._(value);
  }
}

// Usage:
// final age = Age(30); // Valid
// final invalidAge = Age(-5); // Throws ArgumentError

// ======================================================
// EXAMPLE 6: RETURNING DIFFERENT SUBCLASSES
// ======================================================

abstract class Shape {
  factory Shape(String type) {
    switch (type) {
      case 'circle':
        return Circle();
      case 'square':
        return Square();
      default:
        throw ArgumentError('Unknown shape: $type');
    }
  }

  void draw();
}

class Circle implements Shape {
  @override
  void draw() {
    print('Drawing Circle');
  }
}

class Square implements Shape {
  @override
  void draw() {
    print('Drawing Square');
  }
}

// Usage:
// Shape shape = Shape('circle');
// shape.draw(); // Drawing Circle

// ======================================================
// EXAMPLE 7: FACTORY CONSTRUCTOR WITH ENUM
// ======================================================

enum PaymentType { cash, card }

abstract class Payment {
  factory Payment(PaymentType type) {
    switch (type) {
      case PaymentType.cash:
        return CashPayment();
      case PaymentType.card:
        return CardPayment();
    }
  }

  void pay();
}

class CashPayment implements Payment {
  @override
  void pay() {
    print('Paid by cash');
  }
}

class CardPayment implements Payment {
  @override
  void pay() {
    print('Paid by card');
  }
}

// Usage:
// Payment payment = Payment(PaymentType.card);
// payment.pay(); // Paid by card

// ======================================================
// EXAMPLE 8: FACTORY WITH A DEFAULT OBJECT
// ======================================================

class Logger {
  final String type;

  Logger._(this.type);

  factory Logger(String type) {
    if (type == 'console') {
      return Logger._('Console Logger');
    }

    return Logger._('Default Logger');
  }
}

// Usage:
// print(Logger('console').type); // Console Logger
// print(Logger('file').type);    // Default Logger

// ======================================================
// MAIN FUNCTION: RUN ALL EXAMPLES
// ======================================================

void main() {
  // 1. Basic factory
  final user = User('Kasim');
  print(user.name);

  // 2. JSON parsing
  final employee = Employee.fromJson({'name': 'Kasim', 'age': 30});
  print('${employee.name}, ${employee.age}');

  // 3. Singleton
  final config1 = UserData._();
  final config2 = UserData._();
  print(identical(config1, config2)); // true

  // 4. Caching
  final product1 = Product('P101');
  final product2 = Product('P101');
  print(identical(product1, product2)); // true

  // 5. Validation
  final age = Age(30);
  print(age.value);

  // 6. Different subclasses
  Shape shape = Shape('circle');
  shape.draw();

  // 7. Enum-based selection
  Payment payment = Payment(PaymentType.card);
  payment.pay();

  // 8. Default object
  print(Logger('console').type);
  print(Logger('file').type);
}

/*
========================================================
                 IMPORTANT POINTS
========================================================

1. A factory constructor uses the 'factory' keyword.

2. It must return an instance of its class or an
   appropriate subtype.

3. It can return a new object or an existing object.

4. It cannot directly initialize instance fields through
   a generative-constructor initializer list.

5. Factory constructors are useful for:
   - JSON parsing
   - Singleton patterns
   - Caching
   - Validation
   - Choosing a subtype

6. A factory constructor does not automatically create
   a Singleton. The implementation must return the same
   instance when that behaviour is required.

7. JSON parsing does not require a factory constructor.
   It is simply a common and useful pattern.

========================================================
            INTERVIEW-READY DEFINITION
========================================================

A factory constructor in Dart controls which object is
returned. It can return a new object, an existing object,
or an instance of a subtype depending on the logic.

========================================================
*/
