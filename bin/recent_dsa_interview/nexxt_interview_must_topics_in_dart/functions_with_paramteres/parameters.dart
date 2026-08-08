/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"In Dart, function parameters can be required positional,
optional positional in [], or named in {}.

Use required for named params that must be given.
I can also set default values."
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
