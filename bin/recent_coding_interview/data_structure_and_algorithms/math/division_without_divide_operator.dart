// File: division_without_operator_interview.dart

// PATTERN:
// 1. Simulation (Repeated Subtraction)
// 2. Math + Bit Manipulation (Doubling using Shift) ⭐

// PROBLEM:
// Perform integer division without using /, %, ~/
//
// Example:
// 20 / 4 → 5
// 15 / 2 → 7

void main() {
  List<List<int>> tests = [
    [20, 4],
    [15, 2],
    [-20, 4],
    [20, -4],
    [-20, -4],
  ];

  for (var t in tests) {
    int a = t[0], b = t[1];

    print("Input: $a / $b");
    print("Brute Force → ${divideBruteForce(a, b)}");
    print("Optimized   → ${divideOptimized(a, b)}");
    print("-------------------------------");
  }
}

// ============================================================
// 🎯 INTERVIEW FLOW
// ============================================================

// 1️⃣ Understanding:
// "We simulate division using subtraction"

// 2️⃣ Brute Force:
// "Repeated subtraction → O(n)"

// 3️⃣ Optimal ⭐:
// "Use doubling (bit shift) to reduce operations → O(log n)"


// ============================================================
// 1️⃣ BRUTE FORCE
// Pattern: Simulation / Math
// Time: O(n)
// ============================================================

int divideBruteForce(int dividend, int divisor) {
  if (divisor == 0) {
    throw Exception("Division by zero");
  }

  bool isNegative = (dividend < 0) ^ (divisor < 0);

  int a = dividend.abs();
  int b = divisor.abs();

  int quotient = 0;

  while (a >= b) {
    a -= b;
    quotient++;
  }

  return isNegative ? -quotient : quotient;
}


// ============================================================
// 2️⃣ OPTIMIZED ⭐
// Pattern: Bit Manipulation (Doubling)
// Time: O(log n)
// ============================================================

int divideOptimized(int dividend, int divisor) {
  if (divisor == 0) {
    throw Exception("Division by zero");
  }

  bool isNegative = (dividend < 0) ^ (divisor < 0);

  int a = dividend.abs();
  int b = divisor.abs();

  int quotient = 0;

  while (a >= b) {
    int value = b;
    int multiple = 1;

    // double until limit
    while ((value << 1) <= a) {
      value <<= 1;
      multiple <<= 1;
    }

    a -= value;
    quotient += multiple;
  }

  return isNegative ? -quotient : quotient;
}