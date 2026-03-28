/*
🧾 Problem:
Write a Dart program to calculate the factorial of a given number
using both recursive and iterative methods.

📥 Input:
n = 5

📤 Output:
Input: 5
Recursive: 120
Iterative: 120
*/

// 🔹 Recursive Method
int factorialRecursive(int n) {
  if (n == 0 || n == 1) {
    return 1;
  }
  return n * factorialRecursive(n - 1);
}

// 🔹 Iterative Method
int factorialIterative(int n) {
  int result = 1;
  for (int i = 1; i <= n; i++) {
    result *= i;
  }
  return result;
}

void main() {
  int n = 5; // ✅ Static input

  if (n < 0) {
    print("Factorial is not defined for negative numbers");
    return;
  }

  int rec = factorialRecursive(n);
  int itr = factorialIterative(n);

  print("Input: $n");
  print("Recursive: $rec");
  print("Iterative: $itr");
}