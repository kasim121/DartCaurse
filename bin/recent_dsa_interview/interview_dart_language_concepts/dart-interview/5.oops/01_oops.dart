// ============================================================
// OOP (Object-Oriented Programming) - Flutter/Dart Interview
// ============================================================
//
// OOP has four main pillars:
// 1. Encapsulation
// 2. Abstraction
// 3. Inheritance
// 4. Polymorphism
//
// ============================================================



// ============================================================
// 1. Encapsulation
// ============================================================

/*
 Definition:
Encapsulation is the process of wrapping data and the methods that operate on it into a single class and restricting direct access to the data. Access is typically controlled using private variables and getters/setters.
*/

// What problem does it solve?
// It prevents uncontrolled access to data.

// Interview Answer:
//
// "Encapsulation is about protecting an object's data.
// Without encapsulation, anyone can modify data directly,
// which can lead to invalid or unexpected values.
//
// With encapsulation, we control how data is accessed or modified,
// making the code safer and easier to maintain."


// ---------------------
// Without Encapsulation (BAD)
// ---------------------
// Problem: anyone can set invalid balance directly

class BankAccountWithout {
  double balance = 1000;
}

void withoutEncapsulation() {
  final account = BankAccountWithout();
  // input: balance = -5000 (invalid, no check)
  account.balance = -5000;
  print(account.balance); // output: -5000
  // bad: invalid data allowed
}


// ------------------
// With Encapsulation (GOOD)
// ------------------
// Solution: private field + controlled deposit method

class BankAccount {
  double _balance = 1000;

  double get balance => _balance;

  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
    }
  }
}

void withEncapsulation() {
  final account = BankAccount();
  // input: deposit(500)
  account.deposit(500);
  print(account.balance); // output: 1500
  // good: data changed only through safe method
}





// ============================================================
// 2. Abstraction
// ============================================================

// Definition:
// Abstraction means hiding implementation details and exposing
// only the required functionality.

// What problem does it solve?
// It hides unnecessary implementation details.

// Interview Answer:
//
// "Abstraction hides how something works internally.
// Without abstraction, every class needs to know the internal
// implementation.
//
// With abstraction, we expose only what's needed,
// reducing complexity and keeping the code loosely coupled."


// ---------------------
// Without Abstraction (BAD)
// ---------------------
// Problem: code depends on concrete ApiService details

class ApiService {
  List<String> fetchUsers() {
    print("Calling API...");
    return ["John", "Alex"];
  }
}

void withoutAbstraction() {
  final api = ApiService();
  // input: fetchUsers() on concrete class
  final users = api.fetchUsers();
  // output: Calling API...
  print(users); // output: [John, Alex]
  // bad: hard to replace API with local DB later
}


// ------------------
// With Abstraction (GOOD)
// ------------------
// Solution: depend on abstract UserRepository only

abstract class UserRepository {
  List<String> getUsers();
}

class ApiUserRepository implements UserRepository {
  @override
  List<String> getUsers() {
    print("Calling API...");
    return ["John", "Alex"];
  }
}

void withAbstraction() {
  UserRepository repository = ApiUserRepository();
  // input: getUsers() through abstract type
  final users = repository.getUsers();
  // output: Calling API...
  print(users); // output: [John, Alex]
  // good: can switch implementation without changing call site
}





// ============================================================
// 3. Inheritance
// ============================================================

// Definition:
// Inheritance allows one class to reuse another class's
// properties and methods.

// What problem does it solve?
// It reduces duplicate code.

// Interview Answer:
//
// "Inheritance allows us to reuse common functionality.
// Without inheritance, we may write the same code in multiple classes.
//
// With inheritance, common functionality is written once
// and reused by child classes."


// ---------------------
// Without Inheritance (BAD)
// ---------------------
// Problem: same start() code copied in Car and Bike

class CarWithoutInheritance {
  void start() {
    print("Car Started");
  }
}

class BikeWithoutInheritance {
  void start() {
    print("Bike Started"); // same idea, duplicated code
  }
}

void withoutInheritance() {
  // input: Car and Bike with their own start()
  CarWithoutInheritance().start(); // output: Car Started
  BikeWithoutInheritance().start(); // output: Bike Started
  // bad: if start() logic changes, update in many places
}


// ------------------
// With Inheritance (GOOD)
// ------------------
// Solution: write start() once in Vehicle, reuse in children

class Vehicle {
  void start() {
    print("Started");
  }
}

class Car extends Vehicle {}

class Bike extends Vehicle {}

void withInheritance() {
  // input: Car().start() and Bike().start() (inherited)
  Car().start(); // output: Started
  Bike().start(); // output: Started
  // good: change start() only in Vehicle
}





// ============================================================
// 4. Polymorphism
// ============================================================

// Definition:
// Polymorphism allows the same interface to have
// different implementations.

// What problem does it solve?
// It makes the application flexible and easy to extend.

// Interview Answer:
//
// "Polymorphism allows different classes to implement
// the same interface in different ways.
//
// Without polymorphism, the code depends on concrete classes.
//
// With polymorphism, the code depends on an interface,
// making it easier to switch implementations."


// ---------------------
// Without Polymorphism (BAD)
// ---------------------
// Problem: code depends on concrete classes + if/else

class EmailServiceWithout {
  void sendEmail() {
    print("Email Sent");
  }
}

class SmsServiceWithout {
  void sendSms() {
    print("SMS Sent");
  }
}

void withoutPolymorphism() {
  // input: type = "email" or "sms"
  String type = "email";

  if (type == "email") {
    EmailServiceWithout().sendEmail(); // output: Email Sent
  } else if (type == "sms") {
    SmsServiceWithout().sendSms(); // output: SMS Sent
  }
  // bad: new type (WhatsApp) → change this if/else again
}


// ------------------
// With Polymorphism (GOOD)
// ------------------
// Solution: one interface, many implementations

abstract class NotificationService {
  void send();
}

class EmailService implements NotificationService {
  @override
  void send() {
    print("Email Sent");
  }
}

class SmsService implements NotificationService {
  @override
  void send() {
    print("SMS Sent");
  }
}

void withPolymorphism() {
  // input: EmailService through same interface
  NotificationService service = EmailService();
  service.send(); // output: Email Sent

  // input: switch to SmsService — same .send() call
  service = SmsService();
  service.send(); // output: SMS Sent
  // good: add WhatsApp later without changing call site
}





// ============================================================
// Quick Interview Revision
// ============================================================

/*

Encapsulation
-------------
Definition:
Protect data by controlling access.

Solves:
Uncontrolled access to data.

Without:
Anyone can modify data directly.

With:
Data is modified through controlled methods.


Abstraction
-----------
Definition:
Hide implementation details.

Solves:
Reduces complexity and coupling.

Without:
Classes know internal implementation.

With:
Classes only use required functionality.


Inheritance
-----------
Definition:
Reuse code from another class.

Solves:
Duplicate code.

Without:
Same code written multiple times.

With:
Common code written once and reused.


Polymorphism
------------
Definition:
Same interface, different implementations.

Solves:
Rigid and tightly coupled code.

Without:
Changing implementation requires changing existing code.

With:
Implementations can be switched without changing business logic.

*/

void main() {
  print('=== 1. Encapsulation ===');
  print('-- WITHOUT (bad) --');
  withoutEncapsulation();
  print('-- WITH (good) --');
  withEncapsulation();

  print('\n=== 2. Abstraction ===');
  print('-- WITHOUT (bad) --');
  withoutAbstraction();
  print('-- WITH (good) --');
  withAbstraction();

  print('\n=== 3. Inheritance ===');
  print('-- WITHOUT (bad) --');
  withoutInheritance();
  print('-- WITH (good) --');
  withInheritance();

  print('\n=== 4. Polymorphism ===');
  print('-- WITHOUT (bad) --');
  withoutPolymorphism();
  print('-- WITH (good) --');
  withPolymorphism();
}
/*
=== 1. Encapsulation ===
-- WITHOUT (bad) --
-5000.0
-- WITH (good) --
1500.0

=== 2. Abstraction ===
-- WITHOUT (bad) --
Calling API...
[John, Alex]
-- WITH (good) --
Calling API...
[John, Alex]

=== 3. Inheritance ===
-- WITHOUT (bad) --
Car Started
Bike Started
-- WITH (good) --
2
Started

=== 4. Polymorphism ===
-- WITHOUT (bad) --
Email Sent
-- WITH (good) --
Email Sent
SMS Sent

Exited.
*/