/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Coupling means how tightly two classes depend on each other.
High coupling is bad because one class creates another inside.
If Engine changes, Car may also break.
We want low coupling."
==========================================================
*/

class Engine {
  void start() {
    print('Engine started');
  }
}

class Car {
  Engine engine = Engine(); // Direct dependency (high coupling)

  void drive() {
    engine.start();
    print('Car is driving');
  }
}

void main() {
  Car car = Car();
  car.drive();
}
