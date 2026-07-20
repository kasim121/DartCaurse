import 'dart:io';

/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"To take input in Dart, I use stdin.readLineSync().
It gives a String.
If I need a number, I convert it using int.parse()
or double.parse()."
==========================================================
*/



void main() {
  // 1) Ask for name (always a String)
  print('Enter your name:');
  String? nameInput = stdin.readLineSync(); // may be null
  String name = nameInput ?? 'Guest'; // if null, use 'Guest'

  // 2) Ask for age (String → int)
  print('Enter your age:');
  String? ageInput = stdin.readLineSync();
  int age = int.parse(ageInput!); // ! = "I know this is not null"

  // 3) Ask for score (String → double)
  print('Enter your score:');
  String? scoreInput = stdin.readLineSync();
  double score = double.parse(scoreInput!);

  // 4) Print results
  print('');
  print('Hello, $name!');
  print('Age: $age');
  print('Score: $score');
  print('Next year age: ${age + 1}');
}
