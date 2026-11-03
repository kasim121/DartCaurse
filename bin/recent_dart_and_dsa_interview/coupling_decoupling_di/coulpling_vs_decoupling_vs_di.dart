// ===============================================================
// DEPENDENCY INJECTION (DI), COUPLING, AND DECOUPLING IN DART
// ===============================================================
//
// 1. Coupling:
//    The degree of dependency between classes.
//
// 2. Tight coupling:
//    A class directly creates or depends on a specific implementation.
//    Example: Car creates PetrolEngine() inside itself.
//
// 3. Decoupling:
//    Reducing direct dependencies so classes can change independently.
//    An abstraction such as Engine helps achieve this.
//
// 4. Dependency Injection (DI):
//    Providing a class with its dependencies from outside instead of
//    creating them inside the class.
//
// Important:
//    DI is a technique that can help achieve decoupling.
//    DI and decoupling are related, but they are not the same.
//
// Run this file with:
//    dart run di_coupling.dart
// ===============================================================

void main() {
  print('--- 1. TIGHT COUPLING ---');
  final tightlyCoupledCar = TightlyCoupledCar();
  tightlyCoupledCar.start();

  print('\n--- 2. DECOUPLING + CONSTRUCTOR DI ---');
  final petrolCar = Car(PetrolEngine());
  petrolCar.start();

  final dieselCar = Car(DieselEngine());
  dieselCar.start();

  print('\n--- 3. DI WITH A MOCK ENGINE (TESTING EXAMPLE) ---');
  final testCar = Car(MockEngine());
  testCar.start();
}

// ===============================================================
// 1. TIGHT COUPLING
// Car creates a specific engine implementation internally.
// Changing the engine requires modifying this class.
// ===============================================================

class TightlyCoupledCar {
  final PetrolEngine engine = PetrolEngine();

  void start() {
    engine.start();
  }
}

// ===============================================================
// 2. DECOUPLING + DEPENDENCY INJECTION
// Car depends on the Engine abstraction, not a specific engine.
// The engine is supplied from outside through the constructor.
// ===============================================================

abstract class Engine {
  void start();
}

class PetrolEngine implements Engine {
  @override
  void start() {
    print('Petrol engine started');
  }
}

class DieselEngine implements Engine {
  @override
  void start() {
    print('Diesel engine started');
  }
}

// A mock implementation useful when testing Car without a real engine.
class MockEngine implements Engine {
  @override
  void start() {
    print('Mock engine started');
  }
}

class Car {
  final Engine engine;

  // Constructor injection: receive the required dependency from outside.
  Car(this.engine);

  void start() {
    engine.start();
  }
}

// ===============================================================
// 3. FLUTTER / CLEAN ARCHITECTURE-STYLE EXAMPLE
// A use case receives a repository through its constructor.
// ===============================================================

abstract class AuthRepository {
  Future<void> login();
}

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<void> login() async {
    print('User logged in');
  }
}

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<void> execute() async {
    await repository.login();
  }
}

// To try the use-case example, add this inside main():
//
// final AuthRepository repository = AuthRepositoryImpl();
// final loginUseCase = LoginUseCase(repository);
// await loginUseCase.execute();
//
// Since main() above is not async, change its signature to:
// Future<void> main() async { ... }
//
// ===============================================================
// 4. SETTER INJECTION
// Use this when a dependency is optional or may be changed later.
// Constructor injection is usually preferable for required dependencies.
// ===============================================================

class CarWithSetterInjection {
  late Engine engine;

  set setEngine(Engine engine) {
    this.engine = engine;
  }

  void start() {
    engine.start();
  }
}

// Example usage:
// final car = CarWithSetterInjection();
// car.setEngine = PetrolEngine();
// car.start();
//
// Note: Calling start() before assigning engine causes a runtime error.
