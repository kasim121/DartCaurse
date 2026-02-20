// CONCEPT:
// Check divisibility till √n.

// INPUT:
int n = 17;

// OUTPUT:
// true

void main() {
  int n = 17;
  bool isPrime = n > 1;

  for (int i = 2; i * i <= n; i++) {
    if (n % i == 0) {
      isPrime = false;
      break;
    }
  }

  print(isPrime);
}

/*
TRACING:
Check till 4
No divisor found
*/