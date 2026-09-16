/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
A Rune in Dart represents the Unicode code point (unique number) of a character, such as A, ₹, é, or 😀.

A **Rune** in Dart represents the **Unicode code point of a character**.

Unicode gives every character a unique code point, for example, `A`, `₹`, `é`, or `😀` each have their own code point.

A Rune represents this code point, so we use Runes when we need to work with Unicode characters and their code points.

Runes are not only for emojis; emojis are just one example of Unicode characters.

==========================================================
*/

void main() {
  String text = "A₹अ😀";

  print(text.runes);
// output
  /*
  (65, 8377, 2309, 128512)
  */
}
