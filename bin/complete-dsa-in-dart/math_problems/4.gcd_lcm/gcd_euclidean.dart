// CONCEPT:
// Euclidean Algorithm.

// INPUT:
//a=36,b=24

// OUTPUT:
// 12

void main() {
  int a = 36, b = 24;

  while (b != 0) {
    int temp = b;
    b = a % b;
    a = temp;
  }

  print(a);
}

/*
TRACING:
36%24=12
24%12=0
*/