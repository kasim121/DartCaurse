/*
==========================================================
SPEAKING ANSWER

WHAT IS AN EXTENSION
An extension adds a function or getter to an existing type
without changing that type's original code
and without creating a subclass.

Interview:
"I use extension when I want extra behavior on String
or List without creating a new class."
==========================================================
*/

extension StringWordCount on String {
  int get wordCount =>
      trim().isEmpty ? 0 : trim().split(RegExp(r'\s+')).length;
}

void main() {
  const sentence = 'Dart extensions are handy';
  print(sentence.wordCount);
}
