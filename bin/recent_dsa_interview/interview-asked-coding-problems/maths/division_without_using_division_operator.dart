// ============================================================
// PROBLEM: Divide Two Integers
// PLATFORM: LeetCode
// PROBLEM NUMBER: 29
// TOPIC: Math, Bit Manipulation
// DIFFICULTY: Medium
//
// PROBLEM STATEMENT:
// Given two integers, dividend and divisor, divide them
// without using multiplication (*), division (/), or modulo (%).
//
// Return the quotient after dividing dividend by divisor.
// The result must be truncated toward zero.
//
// If the quotient exceeds the 32-bit signed integer range,
// clamp it to the range [-2147483648, 2147483647].
//
// INPUT:
// dividend = 48
// divisor  = 3
//
// OUTPUT:
// 16
//
// EXPLANATION:
// 48 / 3 = 16
//
// APPROACH: Repeated Doubling using Left Shift (<<)
//
// TIME COMPLEXITY: O(log² n)
// SPACE COMPLEXITY: O(1)
// ============================================================

void main() {
  int dividend = 48;
  int divisor = 3;

  int result = Solution().divide(dividend, divisor);

  print("Dividend: $dividend");
  print("Divisor: $divisor");
  print("Quotient: $result");

  // OUTPUT:
  // Dividend: 48
  // Divisor: 3
  // Quotient: 16
}

class Solution {
  int divide(int dividend, int divisor) {
    // STEP 1: Handle integer overflow
    if (dividend == -2147483648 && divisor == -1) {
      return 2147483647;
    }

    // STEP 2: Determine the sign
    // dividend = 48, divisor = 3
    bool negative = (dividend < 0) != (divisor < 0);
    // negative = false

    // STEP 3: Convert to positive values
    int a = dividend.abs(); // a = 48
    int b = divisor.abs();  // b = 3
    int quotient = 0;       // quotient = 0

    // STEP 4: Outer loop
    while (a >= b) {
      // Iteration 1:
      // a = 48, b = 3
      // 48 >= 3 -> true

      int value = b;    // value = 3
      int multiple = 1; // multiple = 1

      // STEP 5: Double the divisor using left shift
      while (value <= a ~/ 2) {
        // Iteration 1:
        // value = 3, multiple = 1
        // 3 <= 48 ~/ 2 (24) -> true
        value <<= 1;    // value = 6
        multiple <<= 1; // multiple = 2

        // Iteration 2:
        // value = 6, multiple = 2
        // 6 <= 24 -> true
        value <<= 1;    // value = 12
        multiple <<= 1; // multiple = 4

        // Iteration 3:
        // value = 12, multiple = 4
        // 12 <= 24 -> true
        value <<= 1;    // value = 24
        multiple <<= 1; // multiple = 8

        // Iteration 4:
        // value = 24, multiple = 8
        // 24 <= 24 -> true
        value <<= 1;    // value = 48
        multiple <<= 1; // multiple = 16

        // Iteration 5:
        // value = 48, multiple = 16
        // 48 <= 24 -> false
        // Exit inner loop.
      }

      // STEP 6: Subtract the largest valid multiple
      // a = 48, value = 48
      a -= value; // a = 48 - 48 = 0

      // STEP 7: Update quotient
      // quotient = 0, multiple = 16
      quotient += multiple; // quotient = 16

      // STEP 8: Check outer loop again
      // a = 0, b = 3
      // 0 >= 3 -> false
      // Exit outer loop.
    }

    // STEP 9: Apply the correct sign
    return negative ? -quotient : quotient;

    // FINAL RESULT: 16
  }
}
