// CONCEPT:
// Nested prime check.

// INPUT:
int n = 10;

// OUTPUT:
// 2 3 5 7

void main() {
  int n = 10;

  for (int i = 2; i <= n; i++) {
    bool prime = true;
    for (int j = 2; j * j <= i; j++) {
      if (i % j == 0) {
        prime = false;
        break;
      }
    }
    if (prime) print(i);
  }
}