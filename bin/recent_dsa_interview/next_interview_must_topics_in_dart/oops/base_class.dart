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