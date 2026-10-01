// ===============================================================
// 🔹 DEPENDENCY INJECTION (DI)
// ===============================================================
//
// Definition:
//   Providing a class its required objects (dependencies)
//   from outside, instead of creating them inside the class.
//
// Easy meaning:
//   Do not create Engine inside Car.
//   Give Engine to Car from outside.
//
// What we inject:
//   Only the required OBJECT the class needs to work.
//   Example: Engine, AuthRepository, ApiClient.
//
// What we do NOT inject:
//   Normal variables of the class  (color, speed, mobile).
//   Methods of the class           (start(), sendOtp()).
//   Those stay inside the class.
//
// Why:
//   Easy to change Petrol / Diesel / Electric.
//   Easy to test with a mock.
//
// Dart / Flutter:
//   Constructor DI : Car(this.engine)
//   Setter DI      : car.setEngine(engine)
//   Project        : GetIt / constructor into UseCase or BLoC
//
// Types:
//   1. Constructor injection — pass dependency in constructor
//   2. Setter injection      — pass dependency using a setter
//
// Interview:
//   "DI means I do not create the dependency inside the class.
//    I pass it from outside. In my project I inject AuthRepository
//    into the use case through the constructor."
//
// ===============================================================

void main() {
  final car = Car(PetrolEngine());
  car.start();
}

abstract class Engine {
  void start();
}

class PetrolEngine implements Engine {
  @override
  void start() {
    print("Petrol engine started");
  }
}

class Car {
  final Engine engine;
  Car(this.engine);

  void start() {
    engine.start();
  }
}
