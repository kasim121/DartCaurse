/*
 * INTERVIEW: Dependency Injection (DI) — Testability & Architecture
 *
 * Q: What is Dependency Injection?
 * A: Supplying dependencies from outside rather than creating them inside a class.
 *    High-level code depends on abstractions, not concrete implementations.
 *
 * Q: Why DI matters in interviews?
 * A: Testability (inject mocks), flexibility (swap implementations), and
 *    adherence to DIP — the D in SOLID.
 *
 * Q: Common DI styles in Dart/Flutter?
 * A: Constructor injection (preferred), named factories, get_it, injectable,
 *    provider/riverpod for widget tree scoping.
 *
 * Q: How do you test with DI?
 * A: Inject a Fake/Mock implementation of the interface in unit tests.
 */

abstract class AuthRepository {
  Future<String> login(String email, String password);
}

class ApiAuthRepository implements AuthRepository {
  @override
  Future<String> login(String email, String password) async {
    // Real HTTP call would go here
    return 'token-from-api';
  }
}

class FakeAuthRepository implements AuthRepository {
  @override
  Future<String> login(String email, String password) async {
    return 'fake-token-for-tests';
  }
}

class AuthService {
  final AuthRepository _repository;

  // Constructor injection — dependency declared, not constructed, inside
  AuthService(this._repository);

  Future<bool> signIn(String email, String password) async {
    final token = await _repository.login(email, password);
    return token.isNotEmpty;
  }
}

void main() async {
  // Production wiring
  final prodService = AuthService(ApiAuthRepository());
  print('prod login: ${await prodService.signIn('a@b.com', 'secret')}');

  // Test wiring — same AuthService, different repository
  final testService = AuthService(FakeAuthRepository());
  print('test login: ${await testService.signIn('test@test.com', 'x')}');
}
