/*
==========================================================
SPEAKING ANSWER

WHAT ARE GENERICS
Generics mean one function or class works for many types,
and the type is still checked at compile time.

firstItem<T> works for List<String> and List<int>
without writing two functions.

Interview:
"Generics avoid rewriting the same code for each type,
and they keep type safety."
==========================================================
*/

T firstItem<T>(List<T> items) => items.first;

void main() {
  print(firstItem<String>(['Ada', 'Grace']));
  print(firstItem<int>([98, 87]));
}
