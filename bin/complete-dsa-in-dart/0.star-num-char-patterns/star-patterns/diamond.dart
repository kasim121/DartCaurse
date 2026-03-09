/*
 
        *
      * * *
    * * * * *
  * * * * * * * 
* * * * * * * * *
* * * * * * * * *
  * * * * * * *
    * * * * *
      * * * 
        *

  
  
  */
import 'dart:io';

void main() {
  int n = 5;
  pyramid(n);
  invertedPyramid(n);
}

void pyramid(int n) {
  for (int i = 0; i < n; i++) {
    for (int j = 0; j < n - i - 1; j++) {
      stdout.write(" ");
    }

    for (int k = 0; k < 2 * i + 1; k++) {
      stdout.write("*");
    }
    for (int h = 0; h < n - i - 1; h++) {
      stdout.write(" ");
    }
    print("");
  }
}

void invertedPyramid(int n) {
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
