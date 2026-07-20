/*
 * INTERVIEW: Dependency Injection (DI) Basics
 *
 * Q: What is Dependency Injection?
 * A: Objects receive their dependencies from outside instead of creating
 *    them internally. Inversion of Control — caller provides deps.
 *
 * Q: Constructor injection in Dart?
 * A: Pass dependencies via constructor parameters (often required).
 *    Most common, testable, dependencies are explicit and immutable.
 *
 * Q: Why not new Service() inside a class?
 * A: Tight coupling — hard to swap implementations, hard to unit test
 *    (can't mock). DI lets you inject fakes in tests.
 *
 * Q: DI in Flutter context?
 * A: Same pattern — inject repositories/services into widgets or blocs.
 *    Tools: get_it, provider, riverpod. Manual constructor injection
 *    works fine for learning and small apps.
 */

void main() {
  // --- WITHOUT DI: tight coupling (bad for tests) ---
  final badService = OrderServiceBad();
  badService.placeOrder('Book');

  // --- WITH DI: dependencies injected via constructor ---
  final fakePayment = FakePaymentGateway(); // test double
  final orderRepo = InMemoryOrderRepository();
  final service = OrderService(
    paymentGateway: fakePayment,
    orderRepository: orderRepo,
  );

  service.placeOrder('Laptop', 999.0);
  print('Orders stored: ${orderRepo.allOrders}');
  print('Payment calls: ${fakePayment.chargeCount}');

  // Swap implementation without changing OrderService
  final realPayment = StripePaymentGateway();
  final prodService = OrderService(
    paymentGateway: realPayment,
    orderRepository: orderRepo,
  );
  prodService.placeOrder('Mouse', 29.0);
  print('Total orders: ${orderRepo.allOrders.length}');
}

// --- Abstractions (depend on interfaces, not concretes) ---

abstract class PaymentGateway {
  Future<bool> charge(double amount);
}

abstract class OrderRepository {
  Future<void> save(String item, double amount);
  List<String> get allOrders;
}

// --- Implementations ---

class StripePaymentGateway implements PaymentGateway {
  @override
  Future<bool> charge(double amount) async {
    print('Stripe charged \$$amount');
    return true;
  }
}

class FakePaymentGateway implements PaymentGateway {
  int chargeCount = 0;

  @override
  Future<bool> charge(double amount) async {
    chargeCount++;
    print('Fake charge \$$amount');
    return true;
  }
}

class InMemoryOrderRepository implements OrderRepository {
  final _orders = <String>[];

  @override
  Future<void> save(String item, double amount) async {
    _orders.add('$item (\$$amount)');
  }

  @override
  List<String> get allOrders => List.unmodifiable(_orders);
}

// --- Service with constructor injection ---

class OrderService {
  OrderService({
    required PaymentGateway paymentGateway,
    required OrderRepository orderRepository,
  })  : _payment = paymentGateway,
        _repo = orderRepository;

  final PaymentGateway _payment;
  final OrderRepository _repo;

  Future<void> placeOrder(String item, double amount) async {
    final ok = await _payment.charge(amount);
    if (ok) await _repo.save(item, amount);
  }
}

// --- Anti-pattern: creates its own dependencies ---

class OrderServiceBad {
  final _payment = StripePaymentGateway(); // tightly coupled!

  Future<void> placeOrder(String item) async {
    await _payment.charge(0);
    print('Order placed (bad): $item');
  }
}
