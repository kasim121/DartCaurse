/*
In Dart, any class, whether it's an abstract class or a concrete (regular) class, can act as an interface when used with the implements keyword. Here's a breakdown:

Abstract Classes: Defined with the abstract keyword and can have abstract methods (without implementation) and concrete methods (with implementation).

Concrete (Regular) Classes: These are classes that can be instantiated and typically have fully implemented methods and properties.



Using Abstract Classes as an Interface
An abstract class is often used as an interface because it can declare abstract methods that must be implemented by the subclass.

*/
abstract class Animal {
  void eat(); // Abstract method
  void sleep() {
    print("Sleeping..."); // Concrete method
  }
}

class Dog implements Animal {
  @override
  void eat() {
    print("Dog is eating.");
  }

  @override
  void sleep() {
    print("Dog is sleeping.");
  }
}

void main() {
  Dog dog = Dog();
  dog.eat(); // Output: Dog is eating.
  dog.sleep(); // Output: Dog is sleeping.
}
