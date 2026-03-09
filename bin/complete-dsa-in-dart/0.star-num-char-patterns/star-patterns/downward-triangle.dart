/*

* * * * *
* * * *
* * * 
* * 
* 


When to Use Which
Use print("") if you want a newline after each output.
Use stdout.write() if you want to continue printing on the same line.

*/
import 'dart:io';

void main() {
  int n = 5;
  printStar(n);
}

void printStar(int n) {
  for (int i = 0; i <= n; i++) {
    for (int j = 0; j < n - i + 1; j++) {
      stdout.write("* ");
    }
    print("");
  }
}
