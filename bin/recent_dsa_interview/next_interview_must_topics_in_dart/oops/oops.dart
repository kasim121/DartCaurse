/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"OOP means I design code using objects and classes, not only step-by-step functions.

In Dart and Flutter interviews, OOP has four pillars, and I explain each with why.

Encapsulation: protect data, expose safe methods. Example balance should not become negative directly.
Abstraction: hide internal details, show only needed API. Caller should not know full internal process.
Inheritance: child reuses parent code, reduces duplication.
Polymorphism: one interface, many implementations. I can switch Email or SMS sending easily.

Why OOP matters in Flutter: widgets, services, models, repositories are all class based.
If I only define names of pillars, it is weak.
I must give problem without it and benefit with it for each pillar.
That is how I convince interviewer I can design maintainable feature code."
==========================================================
*/

// ============================================================
// OOP (Object-Oriented Programming)
// ============================================================
//
// OOP has four pillars:
//
// 1. Encapsulation
// 2. Abstraction
// 3. Inheritance
// 4. Polymorphism
//
// Interview Flow:
// Definition
// ↓
// What problem does it solve?
// ↓
// Without
// ↓
// With
// ↓
// Code Example
//
// ============================================================



// ============================================================
// 1. ENCAPSULATION
// ============================================================

// Definition
// Encapsulation means keeping data and methods together
// while controlling direct access to the data.

// Problem it solves
// It protects the object's state from invalid or
// unauthorized changes.

// Speaking Answer
//
// "Encapsulation is about protecting an object's data.
// Instead of exposing variables directly,
// we expose only the operations that are allowed.
// This keeps the object valid and makes maintenance easier."


// Without Encapsulation
//
// • Data is public.
// • Anyone can change it.
// • Invalid values can be assigned.
// • Object state becomes inconsistent.

class BadBankAccount {
  double balance = 1000;
}

void withoutEncapsulation() {
  final account = BadBankAccount();

  account.balance = -5000; // ❌ Invalid
}


// With Encapsulation
//
// • Data is private.
// • Access happens through methods.
// • Validation can be added.
// • Object always remains valid.

class BankAccount {
  double _balance = 1000;

  double get balance => _balance;

  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
    }
  }
}





// ============================================================
// 2. ABSTRACTION
// ============================================================

// Definition
// Abstraction hides implementation details
// and exposes only the required functionality.

// Problem it solves
// It reduces complexity and removes tight coupling.

// Speaking Answer
//
// "Abstraction means I only know WHAT a class does,
// not HOW it does it.
// This makes replacing implementations much easier."


// Without Abstraction
//
// • UI directly depends on ApiService.
// • If implementation changes,
//   UI also changes.
// • Tight coupling.

class ApiService {
  List<String> fetchUsers() {
    return [];
  }
}


// With Abstraction
//
// • UI depends only on Repository.
// • API can be replaced by
//   Local DB
//   Cache
//   Mock
// without changing UI.

abstract class UserRepository {
  List<String> getUsers();
}

class ApiUserRepository implements UserRepository {
  @override
  List<String> getUsers() {
    return [];
  }
}





// ============================================================
// 3. INHERITANCE
// ============================================================

// Definition
// Inheritance allows one class to reuse another
// class's properties and methods.

// Problem it solves
// It removes duplicate code.

// Speaking Answer
//
// "Inheritance lets child classes reuse
// common functionality from a parent class.
// Instead of writing the same code multiple times,
// we write it once and reuse it."


// Without Inheritance
//
// Car
//   start()
//
// Bike
//   start()
//
// Duplicate code.

class CarWithoutInheritance {
  void start() {}
}

class BikeWithoutInheritance {
  void start() {}
}


// With Inheritance
//
// Vehicle
//   start()
//
// Car extends Vehicle
//
// Bike extends Vehicle
//
// Shared functionality exists only once.

class Vehicle {
  void start() {}
}

class Car extends Vehicle {}

class Bike extends Vehicle {}





// ============================================================
// 4. POLYMORPHISM
// ============================================================

// Definition
// Polymorphism allows one interface
// to have multiple implementations.

// Problem it solves
// It makes code flexible and easy to extend.

// Speaking Answer
//
// "Polymorphism allows different classes
// to implement the same interface.
// Business logic doesn't care which implementation
// is being used."


// Without Polymorphism
//
// Business Logic
//        ↓
//   EmailService
//
// Tomorrow:
// Need SMS
//
// Business logic changes.

class EmailServiceWithout {
  void send() {}
}


// With Polymorphism
//
// Business Logic
//        ↓
// NotificationService
//      ↓      ↓
//   Email     SMS
//
// Business logic never changes.

abstract class NotificationService {
  void send();
}

class EmailService implements NotificationService {
  @override
  void send() {}
}

class SmsService implements NotificationService {
  @override
  void send() {}
}





// ============================================================
// 30 Second Interview Answer
// ============================================================

/*

Encapsulation
-------------
Protects data by controlling access.

Without:
Anyone can modify data.

With:
Only controlled methods modify data.


Abstraction
-----------
Hides implementation details.

Without:
Code depends on implementation.

With:
Code depends only on contracts.


Inheritance
-----------
Reuses common code.

Without:
Duplicate code.

With:
Write once, reuse everywhere.


Polymorphism
------------
One interface,
multiple implementations.

Without:
Changing implementation changes business logic.

With:
Business logic remains unchanged.

*/