/*
============================================================
📌 FILE: dart_oop_master_with_code.dart
============================================================

🎯 GOAL
-------
Master Dart OOP with CLEAR DEFINITIONS + REAL CODE
in an INTERVIEW-READY format.

This SINGLE file covers ALL Dart OOP concepts:

• class & object
• constructor types (default, named, factory)
• this keyword
• encapsulation
• inheritance
• polymorphism
• abstract class
• interface (implicit in Dart)
• mixin
• static members
• final vs const
• factory constructor (singleton)
• operator overloading
• == & hashCode
• private members (library-level)
• runtimeType

Nothing is skipped. Nothing is implicit.
============================================================
*/

void main() {
  print('==============================');
  print('DART OOP MASTER — INTERVIEW DEMO');
  print('==============================\n');

  // --------------------------------------------------------
  // 1️⃣ CLASS & OBJECT
  // --------------------------------------------------------
  Person p1 = Person('Kasim', 25);
  p1.introduce();

  // --------------------------------------------------------
  // 2️⃣ CONSTRUCTORS (DEFAULT + NAMED)
  // --------------------------------------------------------
  Person p2 = Person.named('Ali');
  p2.introduce();

  // --------------------------------------------------------
  // 3️⃣ ENCAPSULATION (PRIVATE + GETTER)
  // --------------------------------------------------------
  BankAccount account = BankAccount();
  account.deposit(1000);
  print('Balance: ${account.balance}');

  // --------------------------------------------------------
  // 4️⃣ INHERITANCE
  // --------------------------------------------------------
  Developer dev = Developer('Flutter');
  dev.work();

  // --------------------------------------------------------
  // 5️⃣ POLYMORPHISM (RUNTIME)
  // --------------------------------------------------------
  Animal animal = Dog();
  animal.sound();

  // --------------------------------------------------------
  // 6️⃣ ABSTRACT CLASS
  // --------------------------------------------------------
  Shape shape = Circle(10);
  print('Circle area: ${shape.area()}');

  // --------------------------------------------------------
  // 7️⃣ INTERFACE (implements)
  // --------------------------------------------------------
  Printer printer = LaserPrinter();
  printer.printDoc();

  // --------------------------------------------------------
  // 8️⃣ MIXIN
  // --------------------------------------------------------
  FlyingFish fish = FlyingFish();
  fish.swim();
  fish.fly();

  // --------------------------------------------------------
  // 9️⃣ STATIC
  // --------------------------------------------------------
  print('App Name: ${AppConfig.appName}');

  // --------------------------------------------------------
  // 🔟 FINAL vs CONST
  // --------------------------------------------------------
  final now = DateTime.now(); // runtime constant
  const pi = 3.14;            // compile-time constant
  print('Now: $now | Pi: $pi');

  // --------------------------------------------------------
  // 1️⃣1️⃣ FACTORY CONSTRUCTOR (SINGLETON)
  // --------------------------------------------------------
  Logger log1 = Logger();
  Logger log2 = Logger();
  print('Same instance: ${identical(log1, log2)}');

  // --------------------------------------------------------
  // 1️⃣2️⃣ OPERATOR OVERLOADING
  // --------------------------------------------------------
  Vector v1 = Vector(2, 3);
  Vector v2 = Vector(1, 1);
  Vector v3 = v1 + v2;
  print('Vector sum: ${v3.x}, ${v3.y}');

  // --------------------------------------------------------
  // 1️⃣3️⃣ == AND hashCode
  // --------------------------------------------------------
  User u1 = User(1, 'A');
  User u2 = User(1, 'A');
  print('Users equal: ${u1 == u2}');

  // --------------------------------------------------------
  // 1️⃣4️⃣ runtimeType
  // --------------------------------------------------------
  print('Runtime type of user: ${u1.runtimeType}');

  print('\n==============================');
  print('END OF OOP MASTER');
  print('==============================');
}

/*
============================================================
1️⃣ CLASS & OBJECT
============================================================
Definition (Interview):
A class is a blueprint; an object is its runtime instance.
*/

class Person {
  String name;
  int age;

  // DEFAULT CONSTRUCTOR
  Person(this.name, this.age);

  // NAMED CONSTRUCTOR
  Person.named(this.name) : age = 0;

  void introduce() {
    print('I am $name, age $age');
  }
}

/*
============================================================
2️⃣ THIS KEYWORD
============================================================
Definition:
`this` refers to the current object instance.
Used to resolve name conflicts and access instance members.
(Shown in constructor shorthand above.)
*/

/*
============================================================
3️⃣ ENCAPSULATION
============================================================
Definition:
Wrapping data + restricting direct access using private members.
*/

class BankAccount {
  double _balance = 0; // private (library-level)

  double get balance => _balance;

  void deposit(double amount) {
    _balance += amount;
  }
}

/*
============================================================
4️⃣ INHERITANCE
============================================================
Definition:
A subclass reuses and extends behavior of a parent class.
*/

class Employee {
  void work() {
    print('Employee working');
  }
}

class Developer extends Employee {
  String tech;

  Developer(this.tech);

  @override
  void work() {
    print('Developer working on $tech');
  }
}

/*
============================================================
5️⃣ POLYMORPHISM
============================================================
Definition:
Same method call behaves differently based on object type.
*/

class Animal {
  void sound() {
    print('Animal sound');
  }
}

class Dog extends Animal {
  @override
  void sound() {
    print('Dog barks');
  }
}

/*
============================================================
6️⃣ ABSTRACT CLASS
============================================================
Definition:
Cannot be instantiated. Used to enforce contracts.
*/

abstract class Shape {
  double area();
}

class Circle extends Shape {
  double radius;

  Circle(this.radius);

  @override
  double area() => 3.14 * radius * radius;
}

/*
============================================================
7️⃣ INTERFACE (IMPLICIT IN DART)
============================================================
Definition:
Dart has no `interface` keyword.
Any class can act as an interface using `implements`.
*/

abstract class Printer {
  void printDoc();
}

class LaserPrinter implements Printer {
  @override
  void printDoc() {
    print('Printing using laser printer');
  }
}

/*
============================================================
8️⃣ MIXIN
============================================================
Definition:
Reuse behavior without inheritance.
*/

mixin Fly {
  void fly() => print('Flying');
}

mixin Swim {
  void swim() => print('Swimming');
}

class FlyingFish with Swim, Fly {}

/*
============================================================
9️⃣ STATIC
============================================================
Definition:
Belongs to class, not instance.
*/

class AppConfig {
  static const appName = 'My Dart App';
}

/*
============================================================
🔟 FINAL vs CONST
============================================================
final → runtime constant
const → compile-time constant
*/

/*
============================================================
1️⃣1️⃣ FACTORY CONSTRUCTOR
============================================================
Definition:
Controls object creation (often used for singleton).
*/

class Logger {
  static final Logger _instance = Logger._internal();

  factory Logger() {
    return _instance;
  }

  Logger._internal();
}

/*
============================================================
1️⃣2️⃣ OPERATOR OVERLOADING
============================================================
Definition:
Custom behavior for operators.
*/

class Vector {
  int x, y;

  Vector(this.x, this.y);

  Vector operator +(Vector other) {
    return Vector(x + other.x, y + other.y);
  }
}

/*
============================================================
1️⃣3️⃣ == AND hashCode
============================================================
Definition:
Override equality for value comparison.
*/

class User {
  int id;
  String name;

  User(this.id, this.name);

  @override
  bool operator ==(Object other) {
    return other is User && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

/*
============================================================
1️⃣4️⃣ PRIVATE MEMBERS (IMPORTANT)
============================================================
• Prefixed with `_`
• Privacy is FILE (library) scoped, not class scoped
*/

/*
============================================================
1️⃣5️⃣ runtimeType
============================================================
Definition:
Returns the actual runtime type of an object.
*/

/*
============================================================
🎯 FINAL INTERVIEW SUMMARY
============================================================

• Dart uses single inheritance
• Interfaces are implicit via implements
• Mixins reuse behavior
• Encapsulation via private members
• Polymorphism via method override
• Factory controls object creation
• Equality requires == and hashCode
• Privacy is library-level

============================================================
END
============================================================
*/
