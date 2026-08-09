/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Coupling means how much one class is stuck to another class.

High coupling means class A directly creates and depends on exact class B inside.
If B changes, A often breaks.
Code becomes hard to replace and hard to test.

In example, if Car does Engine engine = Engine() inside,
Car is tightly coupled to that Engine implementation.
I cannot plug another engine without editing Car.

In interview I explain coupling as dependency strength.
I also say high coupling is not always everywhere evil for tiny private helpers,
but for important services and APIs, high coupling becomes problem as project grows.

So my depth is: definition, bad example, why it hurts testing and change, and why we move to decoupling."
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
