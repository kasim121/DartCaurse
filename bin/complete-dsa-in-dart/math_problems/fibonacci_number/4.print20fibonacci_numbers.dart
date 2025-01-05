void main() {
  for (int i = 0; i < 20; i++) {
    print(fibonacciFun(i));
  }
}

int fibonacciFun(int n) {
  if (n == 0) {
    return 0; // Base case: 0th Fibonacci number is 0.
  } else if (n == 1) {
    return 1; // Base case: 1st Fibonacci number is 1.
  } else {
    return fibonacciFun(n - 1) + fibonacciFun(n - 2); // Recursive case.
  }
}
