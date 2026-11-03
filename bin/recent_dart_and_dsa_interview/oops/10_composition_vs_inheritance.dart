// Composition vs inheritance
// Inheritance models "is-a"; composition models "has-a". Composition often
// keeps components replaceable and avoids overly deep inheritance trees.
class Engine {
  void start() => print('Engine started');
}
class Car {
  final Engine engine; // Car has an Engine: composition
  Car(this.engine);
  void start() {
    engine.start();
    print('Car ready');
  }
}
class Vehicle {
  void move() => print('Moving');
}
class Bicycle extends Vehicle {} // Bicycle is a Vehicle
void main() {
  Car(Engine()).start();
  Bicycle().move();
}
