//1. Single Inheritance
// A class inherits from a single parent class. This is the most common form of inheritance.

//Use Case:
// When you want to extend a class to inherit its properties and methods.
class Parent {
  void display() {
    print("This is the Parent class");
  }
}

class Child extends Parent {
  void show() {
    print("This is the Child class");
  }
}

void main() {
  Child child = Child();
  child.display(); // Access Parent class method
  child.show(); // Access Child class method
}
