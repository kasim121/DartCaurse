
// ============================================================
// PROBLEM: Divide Two Integers Without Using Division Operator
// TOPIC: Math, Bit Manipulation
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
// INPUT:  dividend = 10, divisor = 3
// OUTPUT: 3
//
// INPUT:  dividend = -10, divisor = 3
// OUTPUT: -3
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

  // Edge cases
  print(divide(0, 5));     // Output: 0
  print(divide(1, 2));     // Output: 0
  print(divide(15, 5));    // Output: 3
}

// ============================================================
// FUNCTION: Divide Two Integers
//
// LOGIC:
// 1. Handle division by zero.
// 2. Handle the 32-bit integer overflow case.
// 3. Determine whether the result is negative.
// 4. Convert inputs to positive values.
// 5. Double the divisor using left shift (<<).
// 6. Subtract the largest possible multiple.
// 7. Add the corresponding multiple to the quotient.
// 8. Apply the correct sign.
//
// TIME COMPLEXITY: O(log² n)
// SPACE COMPLEXITY: O(1)
//
// n = absolute value of the dividend
// ============================================================

int divide(int dividend, int divisor) {
  // A divisor of zero is invalid.
  if (divisor == 0) {
    throw ArgumentError('Divisor cannot be zero');
  }

  // Handle 32-bit integer overflow.
  // MIN / -1 exceeds the maximum signed 32-bit integer.
  if (dividend == -2147483648 && divisor == -1) {
    return 2147483647;
  }

  // Result is negative if exactly one input is negative.
  bool isNegative = (dividend < 0) != (divisor < 0);

  // Work with positive values.
  int positiveDividend = dividend.abs();
  int positiveDivisor = divisor.abs();

  int quotient = 0;

  while (positiveDividend >= positiveDivisor) {
    int value = positiveDivisor;
    int multiple = 1;

    // Double the divisor until the next doubling is too large.
    //
    // value << 1 means value * 2 using a bitwise shift.
    while (positiveDividend >= (value << 1)) {
      value <<= 1;
      multiple <<= 1;
    }

    // Subtract the largest possible multiple of the divisor.
    positiveDividend -= value;

    // Add the corresponding quotient contribution.
    quotient += multiple;
  }

  // Apply the correct sign to the quotient.
  return isNegative ? -quotient : quotient;
}

// ============================================================
// CONCEPT EXPLANATION
//
// 1. WHAT IS REPEATED DOUBLING?
//
// Instead of subtracting the divisor one time per loop,
// double it to find larger multiples.
//
// Example:
// Dividend = 20
// Divisor  = 3
//
// Divisor multiples:
// 3, 6, 12
//
// Subtract 12 from 20:
// Remaining = 8
// Quotient  = 4
//
// Double again from 3:
// 3, 6
//
// Subtract 6 from 8:
// Remaining = 2
// Quotient  = 6
//
// Since 2 < 3, stop.
//
// Final quotient = 6
// Remainder = 2
//
// Therefore, 20 / 3 gives quotient 6.
//
// ------------------------------------------------------------
//
// 2. WHAT DOES << MEAN?
//
// value << 1
// Shifts bits left by one position, doubling the value
// for the positive integers used in this algorithm.
//
// Example:
// 3 << 1 = 6
// 6 << 1 = 12
//
// ------------------------------------------------------------
//
// 3. WHY DO WE USE MULTIPLE?
//
// When the divisor is doubled, its quotient contribution
// doubles too.
//
// Example:
// Divisor = 3
//
// 3  represents 1 divisor
// 6  represents 2 divisors
// 12 represents 4 divisors
//
// Therefore, subtracting 12 adds 4 to the quotient.
//
// ------------------------------------------------------------
//
// 4. WHY DO WE CHECK THE SIGN?
//
// Positive / Positive = Positive
// Negative / Negative = Positive
// Negative / Positive = Negative
// Positive / Negative = Negative
//
// The result is negative when exactly one input is negative.
//
// ============================================================
//
// INTERVIEW NOTES:
//
// APPROACH:
// Bit Manipulation + Repeated Doubling
//
// TIME: O(log² n)
// SPACE: O(1)
//
// IMPORTANT EDGE CASES:
// - Divisor is zero.
// - Dividend is zero.
// - Dividend is smaller than divisor.
// - Inputs have different signs.
// - MIN / -1 causes 32-bit overflow.
//
// NOTE:
// This code assumes LeetCode's signed 32-bit input constraints.
// Dart's native integer behavior differs by platform, so the
// input range should be considered when using it elsewhere.
// ============================================================

