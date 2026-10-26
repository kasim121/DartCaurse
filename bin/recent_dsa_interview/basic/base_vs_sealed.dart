
/*
==========================================================
                 BASE CLASS IN DART
==========================================================

SPEAKING ANSWER (INTERVIEW)
----------------------------------------------------------

A base class is a Dart class modifier that controls
how a class can be extended or implemented.

A base class can be extended, but it cannot be implemented
outside its own library.

When a class extends a base class from another library,
the subclass must be declared as base, final, or sealed.

Within the same library, this modifier requirement does
not apply solely because the parent is base.

I use base classes when I want subclasses to inherit
shared implementation while controlling how external
code can extend or implement the class.

REAL-WORLD USE CASES
----------------------------------------------------------
1. Shared payment service implementation.
2. Base repository classes.
3. Common service classes.
4. Class hierarchies where external implementations
   should be restricted.

==========================================================
CASE 1: SINGLE FILE — EXECUTABLE
==========================================================

Save as: base_single.dart

*/

base class Animal {
  void eat() {
    print("Animal is eating");
  }
}

// Allowed: Same library.
class Dog extends Animal {
  void bark() {
    print("Dog is barking");
  }
}

// Allowed: Same library.
final class Cat extends Animal {
  void meow() {
    print("Cat is meowing");
  }
}

// Allowed: Same library.
base class Lion extends Animal {
  void roar() {
    print("Lion is roaring");
  }
}

// Allowed: Same library.
sealed class Bird extends Animal {
  void fly() {
    print("Bird is flying");
  }
}

void main() {
  print("----- BASE CLASS: SINGLE FILE -----");

  final dog = Dog();
  dog.eat();
  dog.bark();

  final cat = Cat();
  cat.eat();
  cat.meow();

  final lion = Lion();
  lion.eat();
  lion.roar();

  final bird = Bird();
  bird.eat();
  bird.fly();
}

/*
EXPECTED OUTPUT
----------------------------------------------------------
----- BASE CLASS: SINGLE FILE -----
Animal is eating
Dog is barking
Animal is eating
Cat is meowing
Animal is eating
Lion is roaring
Animal is eating
Bird is flying

IMPORTANT:
A sealed class is implicitly abstract, so it cannot
be instantiated directly.

The Bird() instantiation above is therefore invalid.

To keep this example executable, replace the Bird class
and its usage with the corrected version below:

sealed class Bird extends Animal {}

final class Sparrow extends Bird {
  void fly() {
    print("Sparrow is flying");
  }
}

Then in main(), replace:

final bird = Bird();
bird.eat();
bird.fly();

with:

final sparrow = Sparrow();
sparrow.eat();
sparrow.fly();

==========================================================
CASE 2: TWO FILES — EXECUTABLE
==========================================================

FILE 1: animal.dart
----------------------------------------------------------

base class Animal {
  void eat() {
    print("Animal is eating");
  }
}

FILE 2: main.dart
----------------------------------------------------------

import 'animal.dart';

// Allowed: External subclass marked final.
final class Dog extends Animal {
  void bark() {
    print("Dog is barking");
  }
}

// Allowed: External subclass marked base.
base class Cat extends Animal {
  void meow() {
    print("Cat is meowing");
  }
}

// Allowed: External subclass marked sealed.
sealed class Bird extends Animal {}

final class Sparrow extends Bird {
  void fly() {
    print("Sparrow is flying");
  }
}

void main() {
  print("----- BASE CLASS: TWO FILES -----");

  final dog = Dog();
  dog.eat();
  dog.bark();

  final cat = Cat();
  cat.eat();
  cat.meow();

  final sparrow = Sparrow();
  sparrow.eat();
  sparrow.fly();
}

EXPECTED OUTPUT
----------------------------------------------------------
----- BASE CLASS: TWO FILES -----
Animal is eating
Dog is barking
Animal is eating
Cat is meowing
Animal is eating
Sparrow is flying

INVALID EXAMPLES
----------------------------------------------------------

// Invalid outside animal.dart's library:
//
// class Fish extends Animal {}
//
// Reason: The external subclass must be base, final,
// or sealed.
//
// Also invalid:
//
// class CustomAnimal implements Animal {}
//
// Reason: A base class cannot be implemented outside
// its own library.

==========================================================
              SEALED CLASS IN DART
==========================================================

SPEAKING ANSWER (INTERVIEW)
----------------------------------------------------------

A sealed class is a Dart class modifier that restricts
its direct subtypes to the same library.

It is implicitly abstract, so it cannot be instantiated
directly.

It is useful when I want to define a fixed set of
possible subtypes and handle them using exhaustive
switch expressions.

For example, in a Flutter application, an API request
can have Loading, Success, or Error states.

A sealed class lets the compiler check whether my switch
expression handles every possible subtype.

REAL-WORLD USE CASES
----------------------------------------------------------
1. API loading, success, and error states.
2. Authentication states.
3. Payment results.
4. BLoC state modelling.
5. Fixed sets of outcomes or events.

==========================================================
CASE 1: SINGLE FILE — EXECUTABLE
==========================================================

Save as: sealed_single.dart

*/

sealed class ApiState {}

final class Loading extends ApiState {}

final class Success extends ApiState {
  final String data;

  Success(this.data);
}

final class Error extends ApiState {
  final String message;

  Error(this.message);
}

String getMessage(ApiState state) {
  return switch (state) {
    Loading() => "Loading...",
    Success(:final data) => "Success: $data",
    Error(:final message) => "Error: $message",
  };
}

void main() {
  print("----- SEALED CLASS: SINGLE FILE -----");

  print(getMessage(Loading()));
  print(getMessage(Success("User loaded")));
  print(getMessage(Error("Network error")));
}

/*
EXPECTED OUTPUT
----------------------------------------------------------
----- SEALED CLASS: SINGLE FILE -----
Loading...
Success: User loaded
Error: Network error

EXPLANATION
----------------------------------------------------------
- ApiState defines the parent type.
- Loading, Success, and Error are its direct subtypes.
- Each subtype represents a possible API state.
- The switch expression handles all three subtypes.
- If another direct subtype is added to this library,
  Dart can report that the switch is no longer exhaustive.

==========================================================
CASE 2: TWO FILES — EXECUTABLE
==========================================================

FILE 1: api_state.dart
----------------------------------------------------------

sealed class ApiState {}

final class Loading extends ApiState {}

final class Success extends ApiState {
  final String data;

  Success(this.data);
}

final class Error extends ApiState {
  final String message;

  Error(this.message);
}

FILE 2: main.dart
----------------------------------------------------------

import 'api_state.dart';

String getMessage(ApiState state) {
  return switch (state) {
    Loading() => "Loading...",
    Success(:final data) => "Success: $data",
    Error(:final message) => "Error: $message",
  };
}

void main() {
  print("----- SEALED CLASS: TWO FILES -----");

  print(getMessage(Loading()));
  print(getMessage(Success("User loaded")));
  print(getMessage(Error("Network error")));
}

EXPECTED OUTPUT
----------------------------------------------------------
----- SEALED CLASS: TWO FILES -----
Loading...
Success: User loaded
Error: Network error

INVALID EXAMPLE
----------------------------------------------------------

// In another library, this is not allowed:
//
// final class Cancelled extends ApiState {}
//
// Reason: A sealed class restricts its direct subtypes
// to the same library.
//
// Multiple files can belong to the same library when
// connected with Dart's part and part of directives.

==========================================================
             BASE VS SEALED — QUICK COMPARISON
==========================================================

base:
- Controls inheritance and implementation.
- Can be extended outside its library using the
  required subclass modifiers.
- Cannot be implemented outside its library.
- Useful for shared implementation.

sealed:
- Restricts direct subtypes to its library.
- Is implicitly abstract.
- Supports exhaustive switch expressions.
- Useful for fixed sets of states and outcomes.

==========================================================
*/
