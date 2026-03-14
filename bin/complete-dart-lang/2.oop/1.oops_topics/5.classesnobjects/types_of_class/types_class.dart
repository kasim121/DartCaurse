/*
/*
CLASS TYPES IN DART

1. Normal Class      → A regular class used to create objects.
2. Abstract Class    → A class that cannot be instantiated and acts as a blueprint for other classes.
3. Interface         → A class used as a contract where all methods must be implemented using `implements`.
4. Mixin             → A reusable piece of code that can be shared across multiple classes using `with`.

(Dart 3 additional types – require Dart ≥3.0)
5. Base Class        → Restricts how other classes can extend or implement it.
6. Sealed Class      → Limits subclassing to the same library.
7. Final Class       → Prevents the class from being extended or implemented.
8. Interface Class   → Forces the class to be used only as an interface.
*/

CLASS TYPES IN DART
This file demonstrates common class types.
Dart 3 modifiers are commented because they require Dart >=3.0
*/

// ----------------------------------------------------
// 1. Normal Class
// Definition: A regular class used to create objects.
// ----------------------------------------------------

class Animal {
  void eat() {
    print("Animal eats");
  }
}

void normalClassExample() {
  Animal a = Animal();
  a.eat();
}

// ----------------------------------------------------
// 2. Abstract Class
// Definition: Cannot be instantiated. Used as a blueprint.
// ----------------------------------------------------

abstract class Vehicle {
  void start(); // abstract method
}

class Car extends Vehicle {
  @override
  void start() {
    print("Car starts");
  }
}

void abstractClassExample() {
  Car c = Car();
  c.start();
}

// ----------------------------------------------------
// 3. Interface (Using implements)
// In Dart every class can act as an interface.
// ----------------------------------------------------

class Machine {
  void run() {
    print("Machine running");
  }
}

class Robot implements Machine {
  @override
  void run() {
    print("Robot running");
  }
}

void interfaceExample() {
  Robot r = Robot();
  r.run();
}

// ----------------------------------------------------
// 4. Mixin
// Definition: Used to reuse code in multiple classes.
// ----------------------------------------------------

mixin Fly {
  void fly() {
    print("Flying");
  }
}

class Bird with Fly {}

void mixinExample() {
  Bird b = Bird();
  b.fly();
}

// ----------------------------------------------------
// Dart 3 FEATURES (COMMENTED)
// These require Dart >=3.0
// ----------------------------------------------------

/*

// 5. Base Class (Dart 3)
base class Person {
  void speak() {
    print("Person speaking");
  }
}

class Student extends Person {}

void baseClassExample() {
  Student s = Student();
  s.speak();
}


// 6. Sealed Class (Dart 3)
sealed class Shape {}

class Circle extends Shape {}

class Square extends Shape {}

void sealedClassExample() {
  Shape shape = Circle();
  print(shape.runtimeType);
}


// 7. Final Class (Dart 3)
final class Database {
  void connect() {
    print("Database connected");
  }
}

void finalClassExample() {
  Database db = Database();
  db.connect();
}


// 8. Interface Class (Dart 3)
interface class Worker {
  void work() {
    print("Working");
  }
}

class Engineer implements Worker {
  @override
  void work() {
    print("Engineer working");
  }
}

void interfaceClassExample() {
  Engineer e = Engineer();
  e.work();
}

*/

// ----------------------------------------------------
// MAIN
// ----------------------------------------------------

void main() {
  normalClassExample();
  abstractClassExample();
  interfaceExample();
  mixinExample();
}