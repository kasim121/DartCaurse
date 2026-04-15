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
  final Engine engine;

  Car(this.engine);

  void drive() {
    engine.start();
    print('Car is driving');
  }
}

void main() {
  // Inject PetrolEngine
  Engine petrolEngine = PetrolEngine();
  Car petrolCar = Car(petrolEngine);
  petrolCar.drive();

  // Inject ElectricEngine
  Engine electricEngine = ElectricEngine();
  Car electricCar = Car(electricEngine);
  electricCar.drive();
}
