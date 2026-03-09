/*

* * * *
* * * *
* * * *
* * * *


When to Use Which
Use print("") if you want a newline after each output.
Use stdout.write() if you want to continue printing on the same line.

*/
import 'dart:io';

void main() {
  printStar();
}

void printStar() {
  for (int i = 0; i < 4; i++) {
    for (int j = 0; j < 4; j++) {
      stdout.write("* ");
    }
    print("");
  }
}
