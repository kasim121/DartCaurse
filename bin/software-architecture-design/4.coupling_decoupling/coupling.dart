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
