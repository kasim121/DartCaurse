/*
🧾 Problem:
Write a Dart program to print the nth Fibonacci number
using both recursive and iterative methods.

Fibonacci series:
0, 1, 1, 2, 3, 5, 8, ...

📥 Input:
n = 6

📤 Output:
Input: 6
Recursive: 8
Iterative: 8
*/

// 🔹 Recursive Method
int fibonacciRecursive(int n) {
  if (n == 0) return 0;
  if (n == 1) return 1;
  return fibonacciRecursive(n - 1) + fibonacciRecursive(n - 2);
}

// 🔹 Iterative Method
int fibonacciIterative(int n) {
  if (n == 0) return 0;
  if (n == 1) return 1;

  int a = 0, b = 1, c = 0;

  for (int i = 2; i <= n; i++) {
    c = a + b;
    a = b;
    b = c;
  }

  return b;
}

void main() {
  int n = 6; // ✅ Static input

  if (n < 0) {
    print("Fibonacci is not defined for negative numbers");
    return;
  }

  int rec = fibonacciRecursive(n);
  int itr = fibonacciIterative(n);

  print("Input: $n");
  print("Recursive: $rec");
  print("Iterative: $itr");
}