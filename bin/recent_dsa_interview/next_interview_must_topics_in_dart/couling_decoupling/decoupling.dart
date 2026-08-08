/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Decoupling means classes depend on abstraction, not concrete class.
I pass Engine from outside using constructor.
Then I can use PetrolEngine or ElectricEngine easily.
This makes code flexible and testable."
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
