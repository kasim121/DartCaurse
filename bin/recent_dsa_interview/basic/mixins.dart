/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Mixin is a way to reuse code in multiple classes without multiple inheritance.

Dart class can extend only one class.
If I need common behavior in many classes, and those classes already have different parents,
mixin helps.
I write mixin and use with keyword.

Example: class RobotDog extends Animal with MachineAbility.
I reuse MachineAbility code safely.

There is also on keyword to restrict mixin to certain parent types.
That keeps mixin usage safer.

Why depth matters: people only say "mixin reuses code".
Better answer includes diamond problem, why multiple extends is not allowed,
and how with solves reuse cleanly in Flutter codebases."
==========================================================


mixin Swimming {
  void swim() {
    print('I can swim');
  }
}

class Fish with Swimming {}

void main() {
  Fish fish = Fish();
  fish.swim();
}

*/

// ==========================================================
// MIXINS IN DART - COMPLETE INTERVIEW REFERENCE
// ==========================================================
//
// MIXIN
// ----------------------------------------------------------
// Definition:
// A mixin is a reusable piece of behavior that can be shared
// across multiple classes without creating an inheritance
// relationship.
//
// Why was it introduced?
// Dart does not support multiple inheritance because it can
// create ambiguity (Diamond Problem).
//
// Instead of:
//
// class RobotDog extends Animal, Machine {}   ❌
//
// Dart allows:
//
// class RobotDog extends Animal with Machine {}   ✅
//
// This keeps inheritance simple while still allowing
// behavior to be reused.
//
// ==========================================================



// ==========================================================
// KEYWORDS
// ----------------------------------------------------------
//
// class
// → Creates objects.
//
// extends
// → Inherits from ONE parent class.
//
// mixin
// → Defines reusable behavior.
//
// with
// → Applies one or more mixins to a class.
//
// on
// → Restricts a mixin so only specific classes can use it.
//
// implements
// → Creates a contract. The class must implement every member.
//
// ==========================================================



// ==========================================================
// 1. NORMAL CLASS
// ----------------------------------------------------------
// A class represents an object.
//
// A class:
//
// ✔ Can have constructors
// ✔ Can be instantiated
// ✔ Can contain variables and methods
// ==========================================================

class Animal {
  void eat() {
    print("Animal is eating");
  }
}



// ==========================================================
// 2. MIXIN
// ----------------------------------------------------------
// A mixin represents reusable behavior.
//
// A mixin:
//
// ✔ Can have methods
// ✔ Can have variables
// ✔ Can have getters/setters
// ✘ Cannot be instantiated
// ✘ Cannot have generative constructors
//
// A mixin is applied using 'with'.
// ==========================================================

mixin Machine {
  int battery = 100;

  void charge() {
    print("Charging...");
  }
}

mixin GPS {
  void locate() {
    print("Finding location...");
  }
}



// ==========================================================
// 3. WITH
// ----------------------------------------------------------
// 'with' applies one or more mixins.
//
// Syntax:
//
// class Child extends Parent
//     with Mixin1, Mixin2 {}
// ==========================================================

class RobotDog extends Animal with Machine, GPS {}



void usingMixins() {
  RobotDog dog = RobotDog();

  dog.eat();       // Animal
  dog.charge();    // Machine
  dog.locate();    // GPS

  print(dog.battery);
}



// ==========================================================
// 4. MULTIPLE MIXINS
// ----------------------------------------------------------
// A class can apply multiple mixins.
//
// Last mixin wins if duplicate members exist.
// ==========================================================

mixin Camera {
  void click() {
    print("Photo clicked");
  }
}

class SmartRobot extends Animal
    with Machine, GPS, Camera {}



// ==========================================================
// 5. MIXIN ORDER
// ----------------------------------------------------------
// If multiple mixins define the same method,
// the LAST mixin wins.
// ==========================================================

mixin A {
  void show() {
    print("Mixin A");
  }
}

mixin B {
  void show() {
    print("Mixin B");
  }
}

class Demo with A, B {}



// ==========================================================
// 6. ON KEYWORD
// ----------------------------------------------------------
// Definition:
//
// 'on' restricts a mixin.
//
// Meaning:
//
// "Only classes that extend or implement this class
// are allowed to use this mixin."
//
// Why?
//
// It allows the mixin to safely use members of Animal.
// ==========================================================

mixin Walker on Animal {

  void walk() {

    eat();

    print("Walking...");
  }
}

class Dog extends Animal with Walker {}



// ==========================================================
// WRONG USAGE OF "on"
//
// Uncomment to see compile error.
//
// class Car with Walker {}
//
// Error:
//
// Walker can only be used on Animal.
// ==========================================================



// ==========================================================
// 7. MIXIN CAN HAVE VARIABLES
// ==========================================================

mixin Counter {

  int count = 0;

  void increment() {
    count++;
  }
}

class CounterDemo with Counter {}



// ==========================================================
// 8. MIXIN CAN HAVE METHODS
// ==========================================================

mixin Printer {

  void printHello() {
    print("Hello");
  }
}



// ==========================================================
// 9. MIXINS CANNOT BE INSTANTIATED
// ==========================================================

// Uncomment

// void test() {
//
//   Machine machine = Machine();
//
// }
//
// Error:
//
// Mixins cannot be instantiated.



// ==========================================================
// 10. MIXINS CANNOT HAVE CONSTRUCTORS
// ==========================================================

// Uncomment

// mixin DemoMixin{
//
//   DemoMixin();
//
// }
//
// Error:
//
// Mixins cannot declare generative constructors.



// ==========================================================
// 11. MIXINS CANNOT EXTEND A CLASS
// ==========================================================

// Uncomment

// mixin Demo extends Animal {}
//
// Error
//
// Use:
//
// mixin Demo on Animal {}
// ==========================================================



// ==========================================================
// 12. EXTENDS
// ----------------------------------------------------------
// A class can extend ONLY ONE class.
//
// Reason:
//
// Prevents ambiguity (Diamond Problem).
// ==========================================================

class Cat extends Animal {}



// Not Allowed

// class Robot extends Animal, Machine {}



// ==========================================================
// 13. IMPLEMENTS
// ----------------------------------------------------------
// Definition:
//
// 'implements' creates a contract.
//
// The class MUST implement every member.
//
// Unlike 'extends',
// no implementation is inherited.
// ==========================================================

class Bird implements Animal {

  @override
  void eat() {
    print("Bird is eating");
  }
}



// ==========================================================
// 14. INTERVIEW DIFFERENCE
// ==========================================================

/*

extends
--------------------------------

Purpose
Inheritance

Relationship

IS-A

Example

Dog IS-A Animal

Implementation inherited?

YES

Parent classes

ONE



with
--------------------------------

Purpose

Reuse behavior

Relationship

HAS BEHAVIOR

Example

RobotDog has Machine behavior

Implementation inherited?

YES

Mixins

Multiple



implements
--------------------------------

Purpose

Create a contract

Relationship

CAN-DO

Example

Bird can behave like Animal

Implementation inherited?

NO

Must override everything.

*/



// ==========================================================
// 15. INTERVIEW SUMMARY
// ==========================================================

/*

class
↓

Creates objects.


extends
↓

Inheritance.

One parent class only.


mixin
↓

Reusable behavior.


with
↓

Applies one or more mixins.


on
↓

Restricts where a mixin can be used.


implements
↓

Creates a contract.

Must implement every member.

*/



// ==========================================================
// MAIN
// ==========================================================

void main() {

  print("========== USING MIXINS ==========");

  usingMixins();


  print("\n========== MULTIPLE MIXINS ==========");

  SmartRobot robot = SmartRobot();

  robot.eat();
  robot.charge();
  robot.locate();
  robot.click();


  print("\n========== MIXIN ORDER ==========");

  Demo().show();       // Mixin B


  print("\n========== ON KEYWORD ==========");

  Dog().walk();


  print("\n========== MIXIN VARIABLES ==========");

  CounterDemo counter = CounterDemo();

  counter.increment();
  counter.increment();

  print(counter.count);


  print("\n========== IMPLEMENTS ==========");

  Bird().eat();
}