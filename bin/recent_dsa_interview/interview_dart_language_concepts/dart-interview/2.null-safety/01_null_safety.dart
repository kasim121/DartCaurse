/*
 * INTERVIEW: Null Safety — String vs String?
 *
 * Q: What is the difference between String and String??
 * A: String is non-nullable — it can NEVER hold null at runtime.
 *    String? is nullable — it can hold a String value OR null.
 *
 * Q: Why did Dart add null safety?
 * A: To eliminate null reference errors at compile time instead of runtime crashes.
 *
 * Q: Can you assign null to a non-nullable variable?
 * A: No. The analyzer rejects it. You must use a nullable type (T?) or provide a value.
 *
 * Q: What about List<String> vs List<String?>?
 * A: List<String> — list cannot be null, elements cannot be null.
 *    List<String?> — list cannot be null, but each element CAN be null.
 *    List<String>? — the list itself CAN be null.
 */

void main() {
  // Non-nullable: must always have a value
  String name = 'Alice';
  // String empty = null; // COMPILE ERROR — cannot assign null to String

  // Nullable: may hold null or a String
  String? nickname = fetchNickname(false);
  print('nickname (null): $nickname'); // null

  nickname = fetchNickname(true);
  print('nickname (set): $nickname'); // Ali

  print('name: $name');

  // Nullable types require a null check before use
  nickname = fetchNickname(true);
  if (nickname != null) {
    print('Length: ${nickname.length}'); // Safe — promoted to String
  }

  // Non-nullable fields in a class must be initialized
  final user = User(id: 1, email: 'a@b.com');
  print('User: ${user.email}, phone: ${user.phone}'); // phone is String? → null
}

String? fetchNickname(bool found) => found ? 'Ali' : null;

class User {
  final int id;
  final String email;   // required, never null
  final String? phone;  // optional, may be null

  User({required this.id, required this.email, this.phone});
}
