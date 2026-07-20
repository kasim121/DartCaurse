/*
 * INTERVIEW: Required Parameters
 *
 * Q: What are required positional parameters?
 * A: Listed in ( ). Caller MUST pass them in order. All positional params are required
 *    unless wrapped in [] (optional positional).
 *
 * Q: What are required named parameters?
 * A: Listed in { } with the required keyword. Caller MUST pass them by name.
 *    Order does not matter: createUser(name: 'A', id: 1).
 *
 * Q: required vs non-required named?
 * A: required named — caller must supply. Non-required named — optional (may have defaults).
 *
 * Q: Can you mix positional and named?
 * A: Yes. Pattern: required positional first, then optional positional [...], then named { }.
 */

void main() {
  // Required positional — order matters, all must be provided
  print(fullName('John', 'Doe')); // John Doe

  // Required named — names mandatory, order flexible
  final user = createUser(id: 42, name: 'Alice');
  print('${user.name} (#${user.id})'); // Alice (#42)

  // Mix: positional + required named
  logEvent('login', level: 'info');
  logEvent('error', level: 'error', code: 500);

  // COMPILE ERRORS (uncomment to see):
  // fullName('John');              // missing positional arg
  // createUser(name: 'Bob');       // missing required named 'id'
  // logEvent(level: 'info');       // missing positional 'event'
}

String fullName(String first, String last) => '$first $last';

({int id, String name}) createUser({required int id, required String name}) {
  return (id: id, name: name);
}

void logEvent(String event, {required String level, int? code}) {
  print('[$level] $event${code != null ? ' ($code)' : ''}');
}
