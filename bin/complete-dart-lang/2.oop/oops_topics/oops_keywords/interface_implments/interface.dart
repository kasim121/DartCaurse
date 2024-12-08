/*
Interfaces in Dart:
No explicit interface keyword: Unlike languages like Java, where you explicitly declare an interface using the
 interface keyword, Dart does not require this. Any class can serve as an interface.

Implements keyword: To implement an interface, you use the implements keyword.
The implementing class must provide concrete implementations for all methods and properties declared in the interface.
*/

abstract class Movable {
  void move(); // Abstract method, no body
}

class Car implements Movable {
  @override
  void move() {
    print("Car is moving");
  }
}

class Bicycle implements Movable {
  @override
  void move() {
    print("Bicycle is moving");
  }
}

void main() {
  Car car = Car();
  car.move(); // Output: Car is moving

  Bicycle bicycle = Bicycle();
  bicycle.move(); // Output: Bicycle is moving
}
/*
extends: Inheritance — extends is used to inherits properties and methods from another class.
mixin: A mixin is a way to reuse methods in multiple classes without inheritance.
implements: The class must implement all methods defined in the interface (abstract class).
abstract: Abstarct class that cannot be instantiated directly but It serves as a base class.
interface: It is a contract that requires a class to implement all of its methods.
*/