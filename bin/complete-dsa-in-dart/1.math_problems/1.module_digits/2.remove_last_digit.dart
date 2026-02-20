// CONCEPT:
// Integer division (~/) removes the last digit.

// INPUT:
int n = 12345;

// OUTPUT:
// 1234

void main() {
  int n = 12345;
  int result = n ~/ 10;
  print(result);
}

/*
TRACING:
12345 ~/ 10 = 1234
*/