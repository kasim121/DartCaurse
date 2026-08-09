/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Decoupling means reducing tight dependency between classes.

Instead of Car creating concrete Engine inside, Car receives Engine from outside.
Better, Engine is abstract.
Then PetrolEngine or ElectricEngine can be passed without changing Car logic.

This is loosely coupled design.
Benefits are clear: I can extend behavior, I can unit test with fake engine,
and high-level flow does not break when low-level implementation changes.

In Flutter architecture, UI or bloc/provider depends on abstract repository,
and real API repository is injected. That is decoupling in real project.

So I connect decoupling with DI and SOLID DIP.
Interviewer sees I understand design, not only one keyword."
==========================================================
*/

abstract class Engine {
  void start();
}

class PetrolEngine implements Engine {
  @override
  void start() {
    print('Petrol Engine started');
  }
}

class ElectricEngine implements Engine {
  @override
  void start() {
    print('Electric Engine started');
  }
}

class Car {
  Engine engine; // Dependency is passed from outside (decoupled)

  Car(this.engine);

  void drive() {
    engine.start();
    print('Car is driving');
  }
}

void main() {
  Engine petrolEngine = PetrolEngine();
  Car car = Car(petrolEngine);
  car.drive();

  // Now, if we want to use a different engine
  Engine electricEngine = ElectricEngine();
  Car electricCar = Car(electricEngine);
  electricCar.drive();
}
