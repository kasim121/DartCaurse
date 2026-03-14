/*
METHOD OVERRIDING AND METHOD OVERLOADING

Method Overriding:
A child class provides its own implementation of a method that already exists in the parent class.

Method Overloading:
Multiple methods have the same name but different parameters.
(Dart does not support true method overloading. Instead it uses optional parameters.)
*/


// -------------------------------
// METHOD OVERRIDING
// -------------------------------

class Animal {
  void sound() {
    print("Animal sound");
  }
}

class Dog extends Animal {
  @override
  void sound() {
    print("Dog barks");
  }
}


// -------------------------------
// METHOD OVERLOADING (Concept)
// Dart alternative using optional parameters
// -------------------------------

void add(int a, int b, [int? c]) {
  if (c != null) {
    print("Sum of three numbers: ${a + b + c}");
  } else {
    print("Sum of two numbers: ${a + b}");
  }
}


// -------------------------------
// MAIN
// -------------------------------

void main() {

  // Method overriding example
  Animal a = Dog();
  a.sound();

  // Method overloading style example
  add(10, 20);
  add(10, 20, 30);
}