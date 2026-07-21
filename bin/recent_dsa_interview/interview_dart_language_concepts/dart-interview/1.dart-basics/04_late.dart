/*
LATE KEYWORD (INTERVIEW)

Speaking as:
"In Dart, `late` means I’m telling the compiler: this non-nullable variable will
definitely be initialized before it’s used — just not right now.
There are two main cases I use it for.
First, deferred assignment: like `late String name;` — I promise I’ll assign it
before reading it, otherwise I get a LateInitializationError at runtime.
Second, lazy initialization: like `late final db = openDatabase();` — the
initializer runs only on first access, and for `late final` only once.
I use it in Flutter for things set in `initState`, dependency injection, or to
break circular dependencies — not as a shortcut to dodge null safety. If
something might truly be null, I use `String?`, not `late`."

What it is:
`late` tells Dart a non-nullable variable will be initialized before first use.
It supports lazy initialization (initializer runs on first access).

Why it matters:
Useful for dependency injection, Flutter initState patterns, and breaking
circular dependencies. Avoids making everything nullable (String?).

Common Q&A:
- late String name; → must assign before read, else LateInitializationError.
- late final db = openDatabase(); → lazy: opens DB on first access.
- late without initializer = "I promise to set this later."
- Do NOT use late to avoid null safety — use it when init timing is deferred.
*/

void main() {
  // --- Basic late: assign before use ---
  late String username;
  username = 'kasim';
  print('username: $username');

  // --- Lazy initialization: runs only on first access ---
  late final String config = _loadConfig();
  print('Before first access, config not loaded yet.');
  print('config: $config');
  print('config again: $config'); // _loadConfig() called only once

  // --- LateInitializationError demo (must use instance field, not local) ---
  final holder = _LateDemo();
  try {
    print('\nAccessing uninitialized late field...');
    holder.readValue(); // throws LateInitializationError at runtime
  } catch (e) {
    print('Caught: $e');
  }

  holder.value = 'abc123';
  print('After assignment: ${holder.readValue()}');

  // --- late final: assign once, can be lazy ---
  late final DateTime startTime = DateTime.now();
  print('\nstartTime (lazy): $startTime');
}

String _loadConfig() {
  print('  → _loadConfig() executed (lazy init)');
  return 'debug=true';
}

class _LateDemo {
  late String value;

  String readValue() => value;
}
