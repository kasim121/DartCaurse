/*

1 2 3 4 5
1 2 3 4
1 2 3 
1 2 
1 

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
  for (int i = 1; i <= n; i++) {
    for (int j = 1; j <= n - i + 1; j++) {
      stdout.write("$j ");
    }
    print("");
  }
}
