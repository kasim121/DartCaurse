/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Pattern matching helps me extract and check values in a clean way.

Before patterns, I manually took values from records, lists, or objects.
With patterns, I can destructure directly into variables and also match conditions
in switch or if-case.

Why it is useful: less code, clearer intent, safer switches with sealed types.
Example: switch on result states and extract data in same step.

In interview I connect patterns with records and sealed classes.
Together they make modern Dart code expressive and safer.
If I only say "pattern extracts values", it is shallow.
I should give why it appeared and one clear example flow."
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