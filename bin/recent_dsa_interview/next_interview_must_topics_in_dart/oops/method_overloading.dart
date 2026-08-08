/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Dart does not support true method overloading.
I cannot create two methods with the same name and different params.

Instead I use optional parameters, named parameters,
or different method names."
==========================================================
*/

void show(String name, [int? age]) {
  if (age == null) {
    print(name);
  } else {
    print('$name, $age');
  }
}

void main() {
  // input: one or two values
  show('Kasim'); // output: Kasim
  show('Kasim', 29); // output: Kasim, 29
}
