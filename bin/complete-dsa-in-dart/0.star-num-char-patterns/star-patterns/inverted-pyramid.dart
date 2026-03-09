/*

* * * * * * * * *
  * * * * * * *
    * * * * *
      * * * 
        *

        space = based on i
        star  = 2 * n - (2 * i + 1)
        space = based on i

*/
import 'dart:io';

void main() {
  int n = 5;
  printStar(n);
}

void printStar(int n) {
  for (int i = 0; i < n; i++) {
    for (int j = 0; j < i; j++) {
      stdout.write(" ");
    }

    for (int k = 0; k < 2 * n - (2 * i + 1); k++) {
      stdout.write("*");
    }
    for (int h = 0; h < i; h++) {
      stdout.write(" ");
    }
    print("");
  }
}
