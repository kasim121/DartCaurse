/*

Abstract methods: Declared with no implementation (no body).
Concrete methods: Declared with a body (implementation).

Abstract Classes in Dart
In Dart:

Abstract classes can have both:
Abstract methods: Declared with no implementation (no body).
Concrete methods: Declared with a body (implementation).
Abstract classes cannot be instantiated directly.

*/
abstract class Animal {
  void sound(); // Abstract method, must be implemented by subclasses
}

class Dog extends Animal {
  @override
  void sound() {
    print("Bark");
  }
}

class Cat extends Animal {
  @override
  void sound() {
    print("Meow");
  }
}

void main() {
  Dog dog = Dog();
  dog.sound(); // Output: Bark

  Cat cat = Cat();
  cat.sound(); // Output: Meow
}
