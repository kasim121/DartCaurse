/*
==========================================================
SPEAKING ANSWER (easy + impressive)
==========================================================
"Dependency Injection means a class should not create what it needs.
It should receive it from outside.

Without DI, Car creates Engine inside itself.
Then Car is tightly coupled — hard to change, hard to test.

With DI, main creates Engine and passes it to Car.
If I use an interface, I can give PetrolEngine or ElectricEngine
without changing Car code.

So DI makes code flexible, testable, and loosely coupled."
==========================================================
*/

/*
==========================================================
DI — Interview / practice notes
==========================================================

DI = someone else creates the dependency and gives it to you.
GetIt = a box that stores those dependencies.

Stages to learn:
0) Mindset — DI vs creating inside class
1) Constructor DI only (no GetIt)
2) GetIt as a box: registerLazySingleton / getIt<T>()
3) registerSingleton vs lazySingleton vs factory
4) Lifecycle helpers (isRegistered, unregister, reset)
5) Read real project service_locator.dart

Flow:
Create → Register (GetIt) → Resolve → Inject → Use

Rule of thumb:
- Shared services (Api, Dio, auth) → lazy singleton
- Short-lived helpers → factory

Speaking:
"main creates Api and gives it to LoginGood."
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
  final Engine engine;

  Car(this.engine);

  void drive() {
    engine.start();
    print('Car is driving');
  }
}

// Constructor DI practice (no GetIt)
class Api {
  void call() => print('API ok');
}

class FakeApi extends Api {
  @override
  void call() => print('fake');
}

class LoginGood {
  final Api api;

  LoginGood(this.api);

  void login() => api.call();
}

void main() {
  // === DI with interface (Engine) ===
  // input: PetrolEngine
  Engine petrolEngine = PetrolEngine();
  Car petrolCar = Car(petrolEngine);
  petrolCar.drive();
  // output: Petrol Engine started
  // output: Car is driving

  // input: ElectricEngine
  Engine electricEngine = ElectricEngine();
  Car electricCar = Car(electricEngine);
  electricCar.drive();
  // output: Electric Engine started
  // output: Car is driving

  // === Constructor DI ===
  // input: real Api
  LoginGood(Api()).login(); // output: API ok
  // input: FakeApi
  LoginGood(FakeApi()).login(); // output: fake
}
