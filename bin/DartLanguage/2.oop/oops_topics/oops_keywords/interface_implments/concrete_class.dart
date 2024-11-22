/*
/*
In Dart, any class, whether it's an abstract class or a concrete (regular) class, can act as an interface when used with the implements keyword. Here's a breakdown:

Abstract Classes: Defined with the abstract keyword and can have abstract methods (without implementation) and concrete methods (with implementation).

Concrete (Regular) Classes: These are classes that can be instantiated and typically have fully implemented methods and properties.


*/

Using a Concrete Class as an Interface
A concrete class can act as an interface, but when you use the implements keyword, you must override all its methods and properties. 
Even if the methods are already implemented in the concrete class, the implementing class has to provide its own implementation.
*/
class Vehicle {
  void drive() {
    print("Driving a vehicle.");
  }

  void stop() {
    print("Vehicle stopped.");
  }
}

class Bike implements Vehicle {
  @override
  void drive() {
    print("Bike is driving.");
  }

  @override
  void stop() {
    print("Bike has stopped.");
  }
}

void main() {
  Bike bike = Bike();
  bike.drive(); // Output: Bike is driving.
  bike.stop(); // Output: Bike has stopped.

// Vehicle is a concrete class with implemented methods.
// Bike implements Vehicle and must override all methods.
}
