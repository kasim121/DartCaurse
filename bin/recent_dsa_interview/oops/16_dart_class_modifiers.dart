// Dart 3 class modifiers
// `abstract`: cannot instantiate directly.
// `interface`: supports implementation but prevents external extension.
// `final`: prevents external subtyping.
// `sealed`: restricts direct subtypes to the same library.
// `base`: allows subtyping via extension/mixin application, not implementation.
// Exact rules depend on Dart version and library boundaries.
abstract interface class AuthRepository {
  Future<bool> signIn(String username);
}
final class ApiAuthRepository implements AuthRepository {
  @override
  Future<bool> signIn(String username) async => username.isNotEmpty;
}
Future<void> main() async {
  final AuthRepository repository = ApiAuthRepository();
  print(await repository.signIn('kasim'));
}
