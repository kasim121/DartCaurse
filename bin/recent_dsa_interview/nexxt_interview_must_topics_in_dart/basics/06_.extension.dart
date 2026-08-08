/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Extension lets me add new methods to an existing type
without changing that class.

Example: I can add capital() to String.
Then I call it like a normal method: 'kasim'.capital()."
==========================================================
*/

void main() {
  String s = "kasim";
  // input: "kasim"
  print(s.capital()); // output: Kasim
}

extension Capital on String {
  String capital() {
    return this[0].toUpperCase() + substring(1);
  }
}
