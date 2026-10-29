```dart
// ============================================================
// PROBLEM: Divide Two Integers Without Using Division Operator
// TOPIC: Math, Binary Search, Bit Manipulation
// DIFFICULTY: Medium
// PLATFORM: LeetCode
// PROBLEM NUMBER: 29
//
// PROBLEM STATEMENT:
// Given two integers, dividend and divisor, calculate the
// quotient without using division (/), multiplication (*),
// or modulo (%) operators.
//
// The result must truncate toward zero.
//
// INPUT:
// dividend = 10, divisor = 3
//
// OUTPUT:
// 3
//
// INPUT:
// dividend = -10, divisor = 3
//
// OUTPUT:
// -3
//
// APPROACH: Bit Manipulation + Repeated Doubling
// ============================================================

void main() {
  print(divide(10, 3));    // Output: 3
  print(divide(20, 4));    // Output: 5
  print(divide(7, 2));     // Output: 3
  print(divide(-10, 3));   // Output: -3
  print(divide(10, -3));   // Output: -3
  print(divide(-10, -3));  // Output: 3
}

// ============================================================
// FUNCTION: Divide Two Integers
//
// LOGIC:
// 1. Handle division by zero.
// 2. Determine whether the result is negative.
// 3. Convert inputs to positive values.
// 4. Repeatedly double the divisor using left shift.
// 5. Subtract the largest possible doubled divisor.
// 6. Add the corresponding quotient value.
// 7. Apply the correct sign.
//
// TIME COMPLEXITY: O(log² n) for this straightforward
// repeated-doubling implementation.
// SPACE COMPLEXITY: O(1)
//
// NOTE:
// LeetCode uses signed 32-bit integer limits.
// ============================================================

int divide(int dividend, int divisor) {
  if (divisor == 0) {
    throw ArgumentError('Divisor cannot be zero');
  }

  // Handle the 32-bit integer overflow case.
  if (dividend == -2147483648 && divisor == -1) {
    return 2147483647;
  }

  bool isNegative = (dividend < 0) != (divisor < 0);

  int remaining = dividend.abs();
  int positiveDivisor = divisor.abs();
  int quotient = 0;

  while (remaining >= positiveDivisor) {
    int value = positiveDivisor;
    int multiple = 1;

    // Double the divisor until it exceeds the remainder.
    while (remaining >= (value << 1)) {
      value <<= 1;
      multiple <<= 1;
    }

    // Subtract the largest possible multiple.
    remaining -= value;
    quotient += multiple;
  }

  return isNegative ? -quotient : quotient;
}
```
