// File: factorial_interview.dart

// PATTERN:
// 1. Math (Iteration)
// 2. Recursion (Alternative)

// PROBLEM:
// Find factorial of a number.
//
// Example:
// 5! = 5 × 4 × 3 × 2 × 1 = 120

void main() {
  List<int> tests = [0, 1, 5, 7,4];

  for (int n in tests) {
    print("n = $n");
    print("Iterative → ${factorialIterative(n)}");
    print("Recursive → ${factorialRecursive(n)}");
    print("---------------------------");
  }
}

// ============================================================
// 🎯 INTERVIEW FLOW
// ============================================================

// 1️⃣ Understanding:
// "Factorial is product of all numbers from n to 1"

// 2️⃣ Iterative:
// "Use loop → O(n), safe"

// 3️⃣ Recursive:
// "Function calls itself → elegant but uses stack"


// ============================================================
// 1️⃣ ITERATIVE ⭐
// Pattern: Math / Loop
// Time: O(n)
// Space: O(1)
// ============================================================

int factorialIterative(int n) {
  if (n < 0) {
    throw Exception("Negative numbers not allowed");
  }

  int result = 1;

  for (int i = 2; i <= n; i++) {
    result *= i;
  }

  return result;
}


// ============================================================
// 2️⃣ RECURSIVE
// Pattern: Recursion
// Time: O(n)
// Space: O(n) (call stack)
// ============================================================

int factorialRecursive(int n) {
  if (n < 0) {
    throw Exception("Negative numbers not allowed");
  }

  if (n == 0 || n == 1) return 1;

  return n * factorialRecursive(n - 1);
}