import 'dart:math';

// CONCEPT:
// Extract first, last, middle and reconstruct number.

// INPUT:
int n = 12345;

// OUTPUT:
// 52341

void main() {
  int n = 12345;
  int last = n % 10;
  int digits = n.toString().length;

  int first = n;
  while (first >= 10) {
    first ~/= 10;
  }

  int middle = (n % pow(10, digits - 1).toInt()) ~/ 10;

  int result =
      last * pow(10, digits - 1).toInt() + middle * 10 + first;

  print(result);
}

/*
TRACING:
first=1,last=5,middle=234
52341
*/