/*
Composition
Definition: Instead of inheriting from another class, 
a class uses instances of other classes as properties to reuse functionality.
*/

class Engine {
  void start() {
    print("Engine started");
  }
}

class Car {
  final Engine engine = Engine();

  void drive() {
    engine.start();
    print("Car is driving");
  }
}

void main() {
  Car car = Car();
  car.drive();
  // Output:
  // Engine started
  // Car is driving
}
