// CONCEPT:
// Multiply base exponent times.

// INPUT:
// base=2, power=3

// OUTPUT:
// 8

void main() {
  int base = 2;
  int power = 3;
  int result = 1;

  for (int i = 0; i < power; i++) {
    result *= base;
  }

  print(result);
}

/*
TRACING:
2×2×2 = 8
*/