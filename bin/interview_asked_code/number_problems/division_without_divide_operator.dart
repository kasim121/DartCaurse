// File: division_without_divide_operator.dart
//
// PROBLEM:
// Perform integer division WITHOUT using /, ~/ or % operators.
// Only +, -, ++, --, and loops allowed.
//
// Example:
// Input:  20, 4
// Output: 5
//
// Input:  15, 2
// Output: 7  (integer division)
//
// Handle negatives and division by zero.

void main() {
  print(divideBruteForce(20, 4));   // 5
  print(divideBruteForce(15, 2));   // 7
  print(divideBruteForce(-20, 4));  // -5
  print(divideBruteForce(20, -4));  // -5
  print(divideBruteForce(-20, -4)); // 5

  print(divideOptimized(20, 4));    // 5
  print(divideOptimized(15, 2));    // 7
  print(divideOptimized(-20, 4));   // -5
  print(divideOptimized(20, -4));   // -5
  print(divideOptimized(-20, -4));  // 5
}

// ----------------------------------------------------------------------
// 1️⃣ BRUTE FORCE APPROACH (Repeated Subtraction)
// Time Complexity:    O(n)
// Space Complexity:   O(1)
// ----------------------------------------------------------------------
int divideBruteForce(int dividend, int divisor) {
  if (divisor == 0) {
    throw Exception("Division by zero not allowed");
  }

  // Determine the sign of the result
  bool isNegative = (dividend < 0) ^ (divisor < 0);

  int a = dividend.abs();
  int b = divisor.abs();

  int quotient = 0;

  // Behind-the-scenes for 20/4:
  // 20 - 4 = 16  (q=1)
  // 16 - 4 = 12  (q=2)
  // 12 - 4 = 8   (q=3)
  // 8 - 4 = 4    (q=4)
  // 4 - 4 = 0    (q=5)
  while (a >= b) {
    a -= b;
    quotient++;
  }

  return isNegative ? -quotient : quotient;
}

// ----------------------------------------------------------------------
// 2️⃣ OPTIMIZED APPROACH (Bit Shifting / Doubling Method)
// Time Complexity:    O(log n)
// Space Complexity:   O(1)
//
// Faster because we subtract in powers of 2:
// Example:  20 / 4
// 4*4=16 → subtract 16 (q+4)
// remaining 4 → subtract 4 (q+1)
// total quotient = 5
// ----------------------------------------------------------------------
int divideOptimized(int dividend, int divisor) {
  if (divisor == 0) {
    throw Exception("Division by zero not allowed");
  }

  bool isNegative = (dividend < 0) ^ (divisor < 0);

  int a = dividend.abs();
  int b = divisor.abs();

  int quotient = 0;

  while (a >= b) {
    int value = b;
    int multiple = 1;

    // Keep doubling value until it exceeds dividend
    // Example (20,4):    
    // value=4  → 8  → 16
    // multiple=1 → 2 → 4
    while ((value << 1) <= a) {
      value <<= 1;     // value = value * 2
      multiple <<= 1;  // multiple = multiple * 2
    }

    a -= value;
    quotient += multiple;
  }

  return isNegative ? -quotient : quotient;
}
