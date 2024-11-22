/*
Special Case: Mixing Multiple Interfaces
You can mix both concrete and abstract classes as interfaces in Dart.
*/
class Vehicle {
  void start() {
    print("Vehicle is starting.");
  }
}

abstract class Flyer {
  void fly(); // Abstract method
}

class FlyingCar implements Vehicle, Flyer {
  @override
  void start() {
    print("FlyingCar is starting.");
  }

  @override
  void fly() {
    print("FlyingCar is flying.");
  }
}

void main() {
  FlyingCar car = FlyingCar();
  car.start(); // Output: FlyingCar is starting.
  car.fly(); // Output: FlyingCar is flying.
}
// Vehicle is a concrete class.
// Flyer is an abstract class.
// FlyingCar implements both, providing its own implementation of all methods.

/*
Conclusion
In Dart, when a class is used as an interface:

It can be abstract or concrete.
You must override all methods and properties, regardless of whether they're abstract or implemented.
*/