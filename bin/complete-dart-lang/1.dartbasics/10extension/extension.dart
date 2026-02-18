/*
 Extensions in Dart allow you to add new functionality to existing classes or
 types without modifying their original source code.
*/

extension StringExt on String {
  String cap() {
    return this[0].toUpperCase() + substring(1);
  }
}

void main() {
  print("kasim".cap());
}


/* O/P
"k" → "K"
"asim" stays same


Kasim

*/