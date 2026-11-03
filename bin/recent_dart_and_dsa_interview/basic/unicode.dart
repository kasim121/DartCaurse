/*
==========================================================
SPEAKING ANSWER

WHAT IS UNICODE
Unicode is the standard for text from many languages
and symbols, including emojis.

A Dart String is UTF-16.
length counts UTF-16 code units.
runes counts Unicode code points.
One emoji can use more than one code unit,
so length and runes can be different.

Interview:
"I use runes when I care about real characters,
not UTF-16 units."
==========================================================
*/

void main() {
  const text = 'Hi 👋';
  print(text);
  print(text.length);
  print(text.runes.length);
}
