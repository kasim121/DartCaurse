
// ============================================================
// DART CONSTRUCTORS
// ============================================================
//
// A constructor initializes an object when it is created.
//
// Main concepts covered:
// 1. Default constructor (implicit)
// 2. Parameterized constructor
// 3. Named constructor
// 4. Const constructor
// 5. Factory constructor
// 6. Redirecting constructor
// 7. Initializer list
// 8. Private constructor
//
// ============================================================


// 1. DEFAULT CONSTRUCTOR
// Dart provides an implicit no-argument constructor when
// no constructor is declared.
//
// Field initializers provide the default values here.

class Guest {
  String name = 'Guest';
  int age = 0;
}


// 2. PARAMETERIZED CONSTRUCTOR
// Accepts values when creating an object.
// `this.name` assigns the argument to the instance field.

class User {
  final String name;
  final int age;

  User(this.name, this.age);

  // 3. NAMED CONSTRUCTOR
  // Provides an alternative way to create a User object.
  User.guest()
      : name = 'Guest',
        age = 0;

  // 4. REDIRECTING CONSTRUCTOR
  // Delegates initialization to another constructor
  // in the same class.
  User.admin() : this('Admin', 30);
}


// 5. CONST CONSTRUCTOR
// Allows compile-time constant instances when all arguments
// and field values satisfy constant-expression requirements.

class AppConfig {
  final String appName;

  const AppConfig(this.appName);
}


// 6. FACTORY CONSTRUCTOR
// Controls object creation and can return an existing instance
// or an instance of a subtype.

class Employee {
  final String name;

  Employee._(this.name);

  factory Employee(String name) {
    if (name.isEmpty) {
      return Employee._('Unknown');
    }

    return Employee._(name);
  }
}


// 7. INITIALIZER LIST
// Initializes fields or validates values before the
// constructor body executes.

class Product {
  final String name;
  final double price;

  Product(String name, double price)
      : name = name,
        price = price {
    if (price < 0) {
      throw ArgumentError('Price cannot be negative');
    }
  }
}


// 8. PRIVATE CONSTRUCTOR
// The underscore makes this constructor private to its library.
// This example uses it to create a singleton instance.

class Database {
  Database._();

  static final Database instance = Database._();
}


// ============================================================
// MAIN FUNCTION
// ============================================================

void main() {
  // 1. Default constructor
  final guest = Guest();
  print('Default: ${guest.name}, ${guest.age}');

  // 2. Parameterized constructor
  final user = User('Kasim', 30);
  print('Parameterized: ${user.name}, ${user.age}');

  // 3. Named constructor
  final guestUser = User.guest();
  print('Named: ${guestUser.name}, ${guestUser.age}');

  // 4. Redirecting constructor
  final admin = User.admin();
  print('Redirecting: ${admin.name}, ${admin.age}');

  // 5. Const constructor
  const config = AppConfig('Maha eHRMS');
  print('Const: ${config.appName}');

  // 6. Factory constructor
  final employee = Employee('');
  print('Factory: ${employee.name}');

  // 7. Initializer list
  final product = Product('Laptop', 50000);
  print('Initializer list: ${product.name}, ${product.price}');

  // 8. Private constructor
  final database = Database.instance;
  print('Private constructor: $database');
}


// ============================================================
// EXPECTED OUTPUT
// ============================================================
//
// Default: Guest, 0
// Parameterized: Kasim, 30
// Named: Guest, 0
// Redirecting: Admin, 30
// Const: Maha eHRMS
// Factory: Unknown
// Initializer list: Laptop, 50000
// Private constructor: Instance of 'Database'
//
// ============================================================
// IMPORTANT NOTES
// ============================================================
//
// 1. Dart supplies an implicit default constructor only when
//    no constructor is declared.
//
// 2. Named constructors provide alternative ways to create objects.
//
// 3. A const constructor enables constant instances when the
//    constructor arguments and field values permit it.
//
// 4. A factory constructor does not have to create a new object.
//
// 5. Redirecting constructors reuse another constructor.
//
// 6. Initializer lists run before the constructor body.
//
// 7. Private constructors restrict access to the library.
//
// 8. These concepts are not eight mutually exclusive types.
//    Some describe object creation, while others describe
//    initialization or access.
