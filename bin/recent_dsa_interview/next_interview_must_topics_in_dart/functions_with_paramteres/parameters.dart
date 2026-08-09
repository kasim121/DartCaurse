/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Parameter types in Dart are a practical interview topic because Flutter APIs use them everywhere.

Required positional means I must pass values in order, like greet('Kasim').
Optional positional uses [], I can skip them.
Named parameters use {}, and call looks clear: login(name: 'Kasim', age: 29).
required named means that named value must be given.
Default value is used when caller does not pass anything.

Why this matters: named parameters make Flutter widgets readable.
Example: Text(style: ..., maxLines: 2) is clearer than many positional values.

In interview I explain each type with one call example,
and I say I choose named + required in public APIs for clarity and safety.
That shows practical understanding, not only syntax memory."
==========================================================
*/

// 1) Required positional parameters
//    - must pass in order
//    - call: greetRequired('Kasim')
void greetRequired(String name) {
  print('Hello $name');
}

// 2) Optional positional parameters
//    - inside [ ]
//    - can skip when calling
//    - call: greetOptional() OR greetOptional('Kasim')
void greetOptional([String? name]) {
  print('Hello ${name ?? 'Guest'}');
}

// 3) Optional named parameters
//    - inside { }
//    - pass by name
//    - call: greetNamed(name: 'Kasim', age: 29)
void greetNamed({String? name, int? age}) {
  print('$name, $age');
}

// 4) Required named parameters
//    - inside { } with required
//    - must pass by name
//    - call: greetRequiredNamed(name: 'Kasim', age: 29)
void greetRequiredNamed({required String name, required int age}) {
  print('$name is $age');
}

// 5) Default parameter values
//    - if not passed, default is used
//    - call: greetDefault() → Guest
void greetDefault([String name = 'Guest']) {
  print('Hello $name');
}

// 6) Named parameters with default values
//    - call: login() → role = user
void login({String role = 'user'}) {
  print(role);
}

void main() {
  // 1) Required positional
  // input: 'Kasim'
  greetRequired('Kasim'); // output: Hello Kasim

  // 2) Optional positional
  greetOptional(); // output: Hello Guest
  greetOptional('Kasim'); // output: Hello Kasim

  // 3) Optional named
  greetNamed(name: 'Kasim', age: 29); // output: Kasim, 29

  // 4) Required named
  greetRequiredNamed(name: 'Kasim', age: 29); // output: Kasim is 29

  // 5) Default positional
  greetDefault(); // output: Hello Guest

  // 6) Named with default
  login(); // output: user
}
