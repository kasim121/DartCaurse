/*
POLYMORPHISM IN DART

Polymorphism means "many forms".

In Dart, a single reference type can refer to different object types,
and the correct method implementation is called based on the actual object.

Types of Polymorphism in Dart:

1. Runtime Polymorphism (Method Overriding)
   - Supported by Dart.
   - Achieved using inheritance and method overriding.
   - Method selection happens at runtime.

2. Compile-time Polymorphism (Method Overloading)
   - Not directly supported in Dart.
   - Dart does not allow multiple methods with the same name but different parameters.
   - Similar behavior can be achieved using optional and named parameters.
*/

// --------------------
// Runtime Polymorphism
// --------------------

class Animal {
  void sound() {
    print('Animal makes a sound');
  }
}

class Dog extends Animal {
  @override
  void sound() {
    print('Dog barks');
  }
}

class Cat extends Animal {
  @override
  void sound() {
    print('Cat meows');
  }
}

void runtimePolymorphismExample() {
  Animal animal1 = Dog();
  Animal animal2 = Cat();

  animal1.sound(); // Dog barks
  animal2.sound(); // Cat meows
}

// -------------------------
// Compile-time Alternative
// -------------------------

class Calculator {
  // Dart uses optional parameters instead of method overloading.
  void add(int a, int b, [int? c]) {
    print(a + b + (c ?? 0));
  }
}

void compileTimeAlternativeExample() {
  Calculator calculator = Calculator();

  calculator.add(10, 20);      // 30
  calculator.add(10, 20, 30);  // 60
}

void main() {
  runtimePolymorphismExample();
  compileTimeAlternativeExample();
}