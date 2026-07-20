/*
 * INTERVIEW: Null-Aware Operators (?., ??=)
 *
 * Q: What does ?. (null-aware access) do?
 * A: If the receiver is null, the whole expression short-circuits to null
 *    instead of throwing. No method/property is called on null.
 *    Example: user?.name — null if user is null, else user.name.
 *
 * Q: What does ??= do?
 * A: Assigns the right-hand value ONLY if the left variable is currently null.
 *    Example: name ??= 'Default' — sets name only when it is null.
 *
 * Q: ?. vs !
 * A: ?. is safe — returns null. ! asserts non-null — crashes if wrong.
 *
 * Q: Can ?. be chained?
 * A: Yes. user?.address?.city — each step short-circuits on null.
 */

void main() {
  demoNullAwareAccess();
  demoNullAwareAssign();
}

void demoNullAwareAccess() {
  // ?. — safe property access on null receiver
  User? user;
  print(user?.name); // null (no crash)

  user = User('Bob', Address('NYC'));
  print(user.name); // Bob — user is non-null here
  print(user.address?.city); // NYC

  User? guest;
  print(guest?.address?.city); // null — chain stops at guest

  // ?. with methods
  print(user.greet()?.toUpperCase()); // HELLO, BOB!

  // ?. + ?? combo — interview favorite
  final city = guest?.address?.city ?? 'Unknown';
  print(city); // Unknown
}

void demoNullAwareAssign() {
  // ??= — assign only if null
  String? cache;
  cache ??= 'loaded from disk';
  print(cache); // loaded from disk

  cache ??= 'should not overwrite';
  print(cache); // still 'loaded from disk'

  // Common pattern: lazy initialization
  final manager = ConfigManager();
  manager.ensureDefault();
  manager.ensureDefault(); // second call does nothing
  print(manager.theme); // dark
}

class User {
  final String name;
  final Address? address;
  User(this.name, [this.address]);
  String? greet() => 'Hello, $name!';
}

class Address {
  final String city;
  Address(this.city);
}

class ConfigManager {
  String? theme;

  void ensureDefault() {
    theme ??= 'dark'; // set once
  }
}
