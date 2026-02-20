// CONCEPT:
// Last digit using %, first digit by reducing number.

// INPUT:
int n = 9876;

// OUTPUT:
// First: 9, Last: 6

void main() {
  int n = 9876;
  int last = n % 10;

  while (n >= 10) {
    n ~/= 10;
  }

  int first = n;
  print("First: $first, Last: $last");
}

/*
TRACING:
9876 -> 987 -> 98 -> 9
*/