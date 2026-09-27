// ===============================================================
// 🔹 3. INHERITANCE
// ===============================================================
//
// Definition:
//   A child class acquires the properties and methods
//   of a parent class.
//
// Easy meaning:
//   Child reuses parent code. Child can add its own extra code.
//
// Why:
//   Write common code once. Avoid copy-paste.
//
// Dart:
//   class Child extends Parent
//   One parent only.
//
// Interview:
//   "Inheritance means the child gets parent fields and methods.
//    Dog extends Animal, so Dog can eat() without rewriting it."
//
// ===============================================================

void main() {
  final dog = Dog();
  dog.eat();
  dog.bark();

  final cat = Cat();
  cat.eat();
  cat.meow();
}

class Animal {
  void eat() {
    print("Animal eats");
  }
}

class Dog extends Animal {
  void bark() {
    print("Dog barks");
  }
}

class Cat extends Animal {
  void meow() {
    print("Cat meows");
  }
}
