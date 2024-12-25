/*

1 
1 2 
1 2 3 
1 2 3 4
1 2 3 4 5

When to Use Which
Use print("") if you want a newline after each output.
Use stdout.write() if you want to continue printing on the same line.



*/
import 'dart:io';

void main() {
  int n = 5;
  printStar1(n);
  print("=========");
  printStar2(n);
}

void printStar1(int n) {
  for (int i = 1; i <= n; i++) {
    for (int j = 1; j <= i; j++) {
      stdout.write("$j ");
    }
    print("");
  }
}

void printStar2(int n) {
  for (int i = 1; i <= n; i++) {
    for (int j = 1; j <= i; j++) {
      // next iteration j can be increment
      stdout.write("$i ");
    }
    print("");
  }

  /*
  1 
  2 2 
  3 3 3 
  4 4 4 4
  5 5 5 5 5
  */
}
