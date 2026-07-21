/*
 * INTERVIEW: Null Safety — String vs String?
 *
 * Speaking as (common / short answer):
 * "String means never null. String? means it can be a String or null.
 * Dart null safety catches null bugs at compile time, not as runtime crashes.
 * I can't assign null to String — I use String?. Before using String?, I null-check
 * it, then Dart promotes it to String so it's safe."
 *
 * Regular answers:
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
 * Q: What about List<String> vs List<String?> vs List<String>??
 * A: List<String>  — list not null, elements not null.
 *    List<String?> — list not null, elements CAN be null.
 *    List<String>? — list itself CAN be null.
 *
 * Q: How do you safely use a nullable value?
 * A: Null check (if x != null), ?? default, ?. call, or ! if you are sure (avoid !).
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

  // Other common null-safe patterns
  print('Default: ${nickname ?? 'Guest'}');
  print('Safe length: ${nickname?.length}');

  // Non-nullable fields in a class must be initialized
  final user = User(id: 1, email: 'a@b.com');
  print('User: ${user.email}, phone: ${user.phone}'); // phone is String? → null
}

String? fetchNickname(bool found) => found ? 'Ali' : null;

class User {
  final int id;
  final String email;  // required, never null
  final String? phone; // optional, may be null

  User({required this.id, required this.email, this.phone});
}
