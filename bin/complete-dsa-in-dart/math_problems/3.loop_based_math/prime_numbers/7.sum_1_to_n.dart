// CONCEPT:
// Accumulate sum using loop.

// INPUT:
int n = 5;

// OUTPUT:
// 15

void main() {
  int n = 5;
  int sum = 0;

  for (int i = 1; i <= n; i++) {
    sum += i;
  }

  print(sum);
}

/*
TRACING:
1+2+3+4+5 = 15
*/