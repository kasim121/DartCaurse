/*

1
0 1
1 0 1
0 1 0 1
1 0 1 0 1

*/
import 'dart:io';

void main() {
  int n = 5;
  printStar(n);
}

void printStar(int n) {
  int start = 1;
  for (int i = 0; i < n; i++) {
    if (i % 2 == 0) {
      start = 1;
    } else {
      start = 0;
    }
    for (int j = 0; j <= i; j++) {
      stdout.write(start);
      start = 1 - start; //flip
    }
    print(" ");
  }
}
