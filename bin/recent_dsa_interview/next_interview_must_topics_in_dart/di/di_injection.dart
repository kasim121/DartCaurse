// ============================================================
// DEPENDENCY INJECTION - COMPLETE PRACTICE FILE
// ============================================================

// ------------------------------------------------------------
// 1. WITHOUT DI
// ------------------------------------------------------------

class Engine {
  void start() {
    print('Engine started');
  }
}

class CarWithoutDI {
  // Car creates its own dependency.
  final Engine engine = Engine();

  void drive() {
    engine.start();
    print('Car is driving');
  }
}


// ------------------------------------------------------------
// 2. CONSTRUCTOR DI
// ------------------------------------------------------------

class CarWithDI {
  final Engine engine;

  // Dependency is received from outside.
  CarWithDI(this.engine);

  void drive() {
    engine.start();
    print('Car is driving');
  }
}


// ------------------------------------------------------------
// 3. DI WITH ABSTRACTION / INTERFACE
// ------------------------------------------------------------

abstract class Payment {
  void pay();
}

class UpiPayment implements Payment {
  @override
  void pay() {
    print('UPI payment');
  }
}

class CardPayment implements Payment {
  @override
  void pay() {
    print('Card payment');
  }
}

class Checkout {
  final Payment payment;

  Checkout(this.payment);

  void makePayment() {
    payment.pay();
  }
}


// ------------------------------------------------------------
// 4. DI FOR TESTING
// ------------------------------------------------------------

class ApiService {
  void getData() {
    print('Real API called');
  }
}

class FakeApiService extends ApiService {
  @override
  void getData() {
    print('Fake API called');
  }
}

class UserRepository {
  final ApiService api;

  UserRepository(this.api);

  void getUser() {
    api.getData();
  }
}


// ------------------------------------------------------------
// 5. SETTER / PROPERTY DI
// ------------------------------------------------------------

class UserRepositoryWithSetter {
  late ApiService api;

  void setApi(ApiService api) {
    this.api = api;
  }

  void getUser() {
    api.getData();
  }
}


// ------------------------------------------------------------
// 6. METHOD DI
// ------------------------------------------------------------

class NotificationService {
  void sendNotification(ApiService api) {
    api.getData();
    print('Notification sent');
  }
}


// ------------------------------------------------------------
// 7. MAIN
// ------------------------------------------------------------

void main() {

  // ==========================================================
  // WITHOUT DI
  // ==========================================================

  print('--- Without DI ---');

  final carWithoutDI = CarWithoutDI();

  carWithoutDI.drive();


  // ==========================================================
  // CONSTRUCTOR DI
  // ==========================================================

  print('\n--- Constructor DI ---');

  final engine = Engine();

  final carWithDI = CarWithDI(engine);

  carWithDI.drive();


  // ==========================================================
  // DI WITH ABSTRACTION
  // ==========================================================

  print('\n--- DI with Abstraction ---');

  final Payment payment = UpiPayment();

  final checkout = Checkout(payment);

  checkout.makePayment();


  // We can easily change the implementation.

  final Payment cardPayment = CardPayment();

  final cardCheckout = Checkout(cardPayment);

  cardCheckout.makePayment();


  // ==========================================================
  // DI FOR TESTING
  // ==========================================================

  print('\n--- DI for Testing ---');

  // Production
  final realRepository = UserRepository(ApiService());

  realRepository.getUser();

  // Testing
  final fakeRepository = UserRepository(FakeApiService());

  fakeRepository.getUser();


  // ==========================================================
  // SETTER / PROPERTY DI
  // ==========================================================

  print('\n--- Setter DI ---');

  final repository = UserRepositoryWithSetter();

  repository.setApi(ApiService());

  repository.getUser();


  // ==========================================================
  // METHOD DI
  // ==========================================================

  print('\n--- Method DI ---');

  final notificationService = NotificationService();

  notificationService.sendNotification(ApiService());
}