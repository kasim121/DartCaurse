/*
RUNES IN DART

Definition:
Runes represent Unicode code points of characters in a string.

They are used when we want to work with special characters,
emoji, or characters from different languages.
*/


/*
WITHOUT RUNES

We normally print characters as strings.
But we cannot directly see the Unicode value of each character.
*/

void withoutRunes() {
  String text = "A";

  print(text); // prints character
}


/*
WITH RUNES

Runes allow us to access the Unicode value of characters.
*/

void withRunes() {
  String text = "A";

  print(text.runes); // prints Unicode code point
}


/*
RUNES WITH EMOJI

Runes are commonly used for emoji or special Unicode characters.
*/

void emojiExample() {
  String emoji = "Kasim😀";

  print(emoji);
  print(emoji.runes);
}


void main() {
  withoutRunes();
  withRunes();
  emojiExample();
}