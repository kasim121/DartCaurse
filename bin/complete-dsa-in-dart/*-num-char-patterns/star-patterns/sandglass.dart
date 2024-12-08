/*

1* 
2* * 
3* * * 
4* * * *
5* * * * *
6* * * *
7* * * 
8* * 
9* 
 

columns = 5
rows = 9

for rowa = i=2*n-1
from 6th row = 2*n-i



*/
import 'dart:io';

void main() {
  int n = 5;
  printStar(n);
}

void printStar(int n) {
  for (int i = 1; i <= 2 * n - 1; i++) {
    int stars = i;
    if (i > n) stars = 2 * n - i;
    for (int j = 1; j <= stars; j++) {
      stdout.write("* ");
    }
    print("");
  }
}
