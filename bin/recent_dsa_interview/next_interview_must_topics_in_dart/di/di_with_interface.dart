/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Dependency Injection means a class should not create what it needs inside itself.
It should receive dependency from outside.

Without DI, Car creates Engine inside constructor body or field.
Then Car is tightly coupled to one Engine type.
Testing becomes hard because I cannot easily pass fake Engine.
If tomorrow I need ElectricEngine, I may edit Car code.

With DI, main or a service locator creates Engine and injects into Car.
If I inject through interface, Car depends on Engine contract, not PetrolEngine concrete class.
Then I can pass PetrolEngine in production and FakeEngine in test.

In Flutter projects we often combine this with GetIt:
register dependency once, resolve later, inject into controller or service.
But core idea is same even without GetIt.

So I justify DI with three points: loose coupling, easy testing, easy replacement.
That is deeper than only saying "pass object in constructor"."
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
