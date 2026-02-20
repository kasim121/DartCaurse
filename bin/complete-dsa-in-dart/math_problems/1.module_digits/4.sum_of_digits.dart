// CONCEPT:
// Extract digits using % and accumulate sum.

// INPUT:
int n = 123;

// OUTPUT:
// 6

void main() {
  int n = 123;
  int sum = 0;

  while (n > 0) {
    sum += n % 10;
    n ~/= 10;
  }

  print(sum);
}

/*
TRACING:
3 + 2 + 1 = 6
*/