// CONCEPT:
// Multiply numbers from 1 to n.

// INPUT:
int n = 5;

// OUTPUT:
// 120

void main() {
  int n = 5;
  int fact = 1;

  for (int i = 1; i <= n; i++) {
    fact *= i;
  }

  print(fact);
}

/*
TRACING:
1×2×3×4×5 = 120
*/