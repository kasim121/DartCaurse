/*
// &  (AND)         -> 1 only if BOTH bits are 1.
// |  (OR)          -> 1 if ANY one bit is 1.
// ^  (XOR)         -> 1 if bits are DIFFERENT.
// ~  (NOT)         -> Flips every bit (0↔1).
// << (Left Shift)  -> Moves bits left (×2 each shift).
// >> (Right Shift) -> Moves bits right (÷2 each shift).
*/
/*
==================================================
29. DIVIDE TWO INTEGERS
LeetCode - Medium
==================================================

Problem:

Given two integers dividend and divisor,
divide two integers without using:

×
/
%

Return the quotient.

The fractional part should be truncated.

Example:

Input:
dividend = 10
divisor = 3

Output:
3

==================================================
APPROACH 1: BRUTE FORCE
PATTERN: MATHEMATICS
==================================================

Definition:

Keep subtracting divisor from dividend.

Every subtraction increases the quotient.

Time Complexity : O(dividend / divisor)
Space Complexity: O(1)

--------------------------------------------------
*/

int divideBruteForce(int dividend, int divisor) {
  // dividend = 10 | divisor = 3
  if (divisor == 0) {
    //(divisor = 3 == 0 false)
    throw ArgumentError("Divisor cannot be zero");
  }

  bool isNegative =
      (dividend < 0) ^
      (divisor < 0); // 10 < 0 ^ divisor < 0 => isNegative = false;

  int a = dividend.abs(); // a = 10
  int b = divisor.abs(); // b = 3

  int quotient = 0;

  while (a >= b) {
    // 10 >= 3 true
    // 7 >= 3  tue
    // 5 >= 3  true
    // 2 >= 3  false;
    a -= b;
    // 10 - 3 = 7
    // 7 = 7 - 3 = 5
    // 5 - 3 = 2
    quotient++;
    // quotient = 0+1
    // quotient = 1+1 = 2
    // quotient = 2+1 = 3
  }
  return isNegative ? -quotient : quotient;
}

// Why this approach gets TLE:
//
// We subtract the divisor only once in each loop.
//
// Example:
// 100 / 2
// 100 -> 98 -> 96 -> ... -> 0
// Total loops = 50
//
// Worst case:
// 2147483647 / 1
// Total loops = 2,147,483,647 ❌
//
// Time Complexity: O(dividend / divisor)
//
// Optimal solution uses bit manipulation (left shifts)
// to subtract large multiples at once.
//
// Time Complexity: O(log n) ✅

/*
==================================================
APPROACH 2: OPTIMAL
PATTERN: BIT MANIPULATION
==================================================

Definition:

Instead of subtracting one divisor at a time,
keep doubling the divisor using left shift (<<).

Example:

3
6
12
24

Subtract the largest possible value each time.

Time Complexity : O(log² n)
Space Complexity: O(1)

--------------------------------------------------
*/

/*
// ==========================================================
// MAIN DIFFERENCE: LEFT SHIFT (<<) vs RIGHT SHIFT (>>
// ==========================================================
//
// LEFT SHIFT (<<)
// ----------------
// • Moves bits to the LEFT.
// • Multiplies the number by 2 for each shift.
//
// Formula:
// n << k = n * (2^k)
//
// Example:
// 5 << 1 = 10
// 5 << 2 = 20
// 5 << 3 = 40
//
// Binary:
// 5 = 00000101
// 5 << 1 = 00001010 (10)
//
// ----------------------------------------------------------
//
// RIGHT SHIFT (>>
// ----------------
// • Moves bits to the RIGHT.
// • Divides the number by 2 for each shift.
//
// Formula:
// n >> k = n / (2^k)
//
// Example:
// 40 >> 1 = 20
// 40 >> 2 = 10
// 40 >> 3 = 5
//
// Binary:
// 40 = 00101000
// 40 >> 1 = 00010100 (20)
//
// ==========================================================
// EASY TRICK TO REMEMBER
// ==========================================================
//
// <<  = Increase value (Multiply by 2)
//
// >>  = Decrease value (Divide by 2)
//
// Think of:
//
// <<  ← Moving LEFT  → Number gets BIGGER 📈
//
// >>  → Moving RIGHT → Number gets SMALLER 📉
//
// ==========================================================
// USED IN "DIVIDE TWO INTEGERS"
// ==========================================================
//
// Left Shift (<<):
// Used to quickly find larger multiples of the divisor.
//
// Example:
// 3 << 5 = 96
//
// Right Shift (>>):
// Sometimes used to reduce/search values efficiently,
// but the main division algorithm primarily relies on
// LEFT SHIFT to build large multiples.
// ==========================================================
*/

int divideOptimal(int dividend, int divisor) {
  if (divisor == 0) {
    throw ArgumentError("Divisor cannot be zero");
  }

  bool isNegative = (dividend < 0) ^ (divisor < 0); // 100 < 0 ^ 3 < 0 => false

  int a = dividend.abs(); // a = |100| = 100
  int b = divisor.abs(); // b = |3| = 3

  int quotient = 0;

  // a = 100                               | a = 4
  // b = 3                                 | b = 3
  // quotient = 0                          | quotient = 32

  while (a >= b) {
    // 100 >= 3 -> true                    | 4 >= 3 -> true

    int temp = b;
    // temp = 3                            | temp = 3

    int multiple = 1;
    // multiple = 1                        | multiple = 1

    while (a >= (temp << 1)) {
      // (100 >= (3 << 1))                 | (4 >= (3 << 1))
      // (100 >= (3 * (2^1)))              | (4 >= (3 * (2^1)))
      // (100 >= (3 * 2))                  | (4 >= (3 * 2))
      // (100 >= 6) -> true                | (4 >= 6) -> false

      temp <<= 1;
      // temp = 3 * 2 = 6
      // temp = 6

      multiple <<= 1;
      // multiple = 1 * 2 = 2

      // (100 >= (6 << 1))
      // (100 >= 12) -> true
      //
      // temp = 12
      // multiple = 4
      //
      // (100 >= 24) -> true
      //
      // temp = 24
      // multiple = 8
      //
      // (100 >= 48) -> true
      //
      // temp = 48
      // multiple = 16
      //
      // (100 >= 96) -> true
      //
      // temp = 96
      // multiple = 32
      //
      // (100 >= 192) -> false
    }

    a -= temp;
    // a = 100 - 96 = 4                    | a = 4 - 3 = 1

    quotient += multiple;
    // quotient = 0 + 32 = 32             | quotient = 32 + 1 = 33
  }

  // 1 >= 3 -> false
  // return 33

  return isNegative ? -quotient : quotient;
}
void main() {
  int dividend = 10;
  int divisor = 3;

  print(divideBruteForce(dividend, divisor));
  print(divideOptimal(dividend, divisor));
}
