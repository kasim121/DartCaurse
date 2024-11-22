/*

extends: Used for class inheritance. A class inherits behavior and properties from a superclass.
mixin: Used to add functionality to a class without forming an inheritance relationship. A class can use multiple mixins.
abstract: Defines a class with abstract methods that must be implemented by subclasses. It cannot be instantiated directly.
implements: Used when a class must conform to an interface, providing concrete implementations for methods defined by the interface.
*/

class Car {
  void drive() {
    print("Car is driving");
  }
}

class Sedan extends Car {
  @override
  void drive() {
    print("Sedan is driving");
  }
}

void main() {
  Sedan mySedan = Sedan();
  mySedan.drive(); // Output: Sedan is driving
}
