/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"base class is a Dart class modifier for controlling inheritance.

If I mark a class as base, other libraries cannot implement it freely in unsafe ways.
Subclass outside must follow inheritance rules, and subclasses themselves are expected
to be marked base, final, or sealed in valid hierarchy design.

Why this exists: large projects need safer class hierarchy.
If any class can be extended or implemented carelessly, polymorphism assumptions break.

I compare quickly:
final class = cannot extend further,
sealed class = known subtypes in same library,
base class = inheritance allowed but more controlled.

This comparison shows I understand modern Dart class modifiers, not only old class keyword."
==========================================================
*/

// ==========================================================
// BASE CLASS
// ==========================================================
//
// Definition:
// A base class is a class that allows inheritance,
// but forces every subclass to also declare itself as
// base, final, or sealed.
//
// Why?
// It protects the class hierarchy by making inheritance
// explicit and controlled.
//
// ==========================================================



// ==========================================================
// BASE CLASS
// ==========================================================

base class Animal {
  void eat() {
    print("Eating");
  }
}



// ==========================================================
// Allowed
// ----------------------------------------------------------
// A subclass of a base class must also be marked as
// base, final, or sealed.
// ==========================================================

base class Dog extends Animal {}

final class Cat extends Animal {}

sealed class Bird extends Animal {}



// ==========================================================
// Not Allowed
// ==========================================================

// class Fish extends Animal {}
//
// ❌ Compile-time Error
//
// Because Animal is a base class.
//
// Fish must also be:
//
// base class Fish extends Animal {}
//
// OR
//
// final class Fish extends Animal {}
//
// OR
//
// sealed class Fish extends Animal {}



// ==========================================================
// MAIN
// ==========================================================

void main() {
  Dog().eat();
  Cat().eat();
}