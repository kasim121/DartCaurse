/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Pattern matching helps me extract and check values easily.
Instead of reading $1 or list[0] manually,
I destructure values directly into variables.
It makes Dart code shorter and clearer."
==========================================================
*/

// ==========================================================
// PATTERN
//
// Definition:
// A Pattern is a Dart feature used to take values out,
// check them, or match them.
//
// Why it was introduced:
// Before Patterns, we manually accessed values using
// $1, $2, list[index], or object.property.
// Patterns let us extract values directly into variables,
// making the code cleaner, shorter, and easier to read.
// ==========================================================


// ==========================================================
// RECORD
//
// A Record groups multiple values together.
// ==========================================================

(String, int) getUser() {
  return ("String", 9);
}


// ==========================================================
// WITHOUT PATTERN
//
// We manually extract values from the Record
// using $1, $2, etc.
// ==========================================================

void withoutPattern() {
  final val = getUser();

  print(val.$1);
  print(val.$2);
}


// ==========================================================
// WITH PATTERN
//
// We directly extract the Record values into
// separate variables.
// ==========================================================

void withPattern() {
  final val = getUser();

  final (name, age) = val;

  print(name);
  print(age);
}


void main() {
  print("WITHOUT PATTERN");
  withoutPattern();

  print("\nWITH PATTERN");
  withPattern();
}