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
// or modulo (%) operators for the calculation.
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

  // Special 32-bit overflow case
  print(divide(-2147483648, -1)); // Output: 2147483647
}

// ============================================================
// FUNCTION: Divide Two Integers
//
// LOGIC:
// 1. Check whether the divisor is zero.
// 2. Handle the special 32-bit overflow case.
// 3. Determine whether the result should be negative.
// 4. Convert both inputs to their absolute values.
// 5. Double the divisor using the left-shift operator (<<).
// 6. Subtract the largest possible divisor multiple.
// 7. Add the corresponding contribution to the quotient.
// 8. Repeat until the dividend's remaining magnitude is
//    smaller than the divisor.
// 9. Apply the correct sign and return the quotient.
//
// TIME COMPLEXITY: O(log² n)
// SPACE COMPLEXITY: O(1)
//
// n = absolute magnitude of the dividend.
// ============================================================

int divide(int dividend, int divisor) {

  // ==========================================================
  // STEP 1: HANDLE DIVISION BY ZERO
  // ==========================================================

  if (divisor == 0) {
    // A divisor of zero is invalid.
    //
    // Example:
    // divide(10, 0)
    //
    // Condition: 0 == 0 -> TRUE
    // Throw an error and stop this function.
    //
    // The remaining code does not execute unless the exception
    // is caught by the caller.

    throw ArgumentError('Divisor cannot be zero');
  }

  // ==========================================================
  // STEP 2: HANDLE 32-BIT INTEGER OVERFLOW
  // ==========================================================

  if (dividend == -2147483648 && divisor == -1) {

    // This condition handles one special case.
    //
    // dividend = -2147483648
    // divisor  = -1
    //
    // Mathematical result:
    // -2147483648 / -1 = 2147483648
    //
    // Maximum signed 32-bit integer:
    // 2147483647
    //
    // The mathematical answer exceeds the allowed maximum
    // by one, so return the maximum permitted value instead.

    return 2147483647;
  }

  // ==========================================================
  // STEP 3: DETERMINE THE SIGN OF THE RESULT
  // ==========================================================

  bool isNegative = (dividend < 0) != (divisor < 0);

  // WHAT DOES != MEAN?
  // != is the NOT EQUAL TO operator.
  //
  // Each comparison returns true or false.
  //
  // Case 1: Both positive
  // false != false -> false
  //
  // Case 2: Both negative
  // true != true -> false
  //
  // Case 3: Dividend negative, divisor positive
  // true != false -> true
  //
  // Case 4: Dividend positive, divisor negative
  // false != true -> true
  //
  // Therefore:
  // Different signs -> Negative result.
  // Same signs      -> Positive result.
  //
  // We save the sign now because the division algorithm
  // will work with positive magnitudes.

  // ==========================================================
  // STEP 4: CONVERT BOTH INPUTS TO POSITIVE MAGNITUDES
  // ==========================================================

  int positiveDividend = dividend.abs();
  int positiveDivisor = divisor.abs();

  // WHAT DOES abs() MEAN?
  // abs() returns the absolute value of a number.
  // It removes the negative sign.
  //
  // Example:
  // (-43).abs() = 43
  // (-8).abs()   = 8
  // (43).abs()   = 43
  //
  // Example input:
  // dividend = -43
  // divisor  = 8
  //
  // positiveDividend = 43
  // positiveDivisor  = 8
  //
  // WHY TWO DIFFERENT VARIABLE NAMES?
  //
  // positiveDividend:
  // Initially stores the absolute value of the dividend.
  // During the algorithm, it is reduced as we subtract
  // divisor multiples. It therefore represents the amount
  // remaining to be divided.
  //
  // positiveDivisor:
  // Stores the absolute value of the divisor.
  // It remains unchanged throughout the algorithm.

  // ==========================================================
  // STEP 5: INITIALIZE THE QUOTIENT
  // ==========================================================

  int quotient = 0;

  // The quotient stores the answer calculated so far.
  //
  // Initially, no divisor has been subtracted.
  // Therefore, quotient = 0.

  // ==========================================================
  // STEP 6: OUTER WHILE LOOP
  // ==========================================================

  while (positiveDividend >= positiveDivisor) {

    // This condition checks whether at least one complete
    // divisor can still be subtracted.
    //
    // Example:
    // positiveDividend = 20
    // positiveDivisor  = 3
    //
    // 20 >= 3 -> TRUE
    //
    // Enter the loop.
    //
    // When positiveDividend becomes 2:
    // 2 >= 3 -> FALSE
    //
    // The outer loop stops because 2 is smaller than 3.

    // --------------------------------------------------------
    // STEP 7: INITIALIZE THE CURRENT DIVISOR MULTIPLE
    // --------------------------------------------------------

    int value = positiveDivisor;
    int multiple = 1;

    // value:
    // The current divisor multiple we are considering.
    //
    // multiple:
    // The number of original divisors represented by value.
    //
    // Initially:
    // value = 3
    // multiple = 1
    //
    // Meaning:
    // value represents one divisor: 3.
    //
    // These variables are reset at the beginning of every
    // outer-loop iteration.

    // ========================================================
    // STEP 8: INNER WHILE LOOP - REPEATED DOUBLING
    // ========================================================

    while (positiveDividend >= (value << 1)) {

      // WHAT DOES << 1 MEAN?
      //
      // The left-shift operator shifts bits one position left.
      // For the positive values used here, this doubles value.
      //
      // Examples:
      // 3 << 1 = 6
      // 6 << 1 = 12
      // 12 << 1 = 24
      //
      // We check the next doubled value BEFORE accepting it.
      //
      // If the next doubled value is not greater than the
      // amount remaining, we can use it.

      value <<= 1;

      // Double the current divisor multiple.
      //
      // Example:
      // value = 3
      // value <<= 1
      // value becomes 6.

      multiple <<= 1;

      // Double the quotient contribution as well.
      //
      // Initially:
      // multiple = 1
      //
      // After one doubling:
      // multiple = 2
      //
      // After another doubling:
      // multiple = 4
      //
      // WHY?
      //
      // 3 represents 1 divisor.
      // 6 represents 2 divisors.
      // 12 represents 4 divisors.
      //
      // The value and its corresponding quotient contribution
      // must always be doubled together.
    }

    // ========================================================
    // STEP 9: SUBTRACT THE LARGEST USABLE MULTIPLE
    // ========================================================

    positiveDividend -= value;

    // Remove the largest divisor multiple found by the
    // inner loop.
    //
    // Example:
    // positiveDividend = 20
    // value = 12
    //
    // positiveDividend = 20 - 12 = 8
    //
    // The remaining amount is now 8.

    // ========================================================
    // STEP 10: UPDATE THE QUOTIENT
    // ========================================================

    quotient += multiple;

    // Add the number of original divisors represented by
    // the value we just subtracted.
    //
    // Example:
    // quotient = 0
    // multiple = 4
    //
    // quotient = 0 + 4 = 4
    //
    // We subtracted 12, which represents four divisors of 3.
    //
    // The quotient calculated so far is 4.

  } // OUTER WHILE LOOP ENDS

  // ==========================================================
  // STEP 11: APPLY THE CORRECT SIGN
  // ==========================================================

  return isNegative ? -quotient : quotient;

  // This is the ternary operator:
  //
  // condition ? valueIfTrue : valueIfFalse
  //
  // If isNegative is true:
  // Return -quotient.
  //
  // If isNegative is false:
  // Return quotient.
}

// ============================================================
// COMPLETE TRACE: divide(20, 3)
//
// INPUT:
// dividend = 20
// divisor  = 3
//
// ============================================================
//
// STEP 1: DIVISOR ZERO CHECK
//
// divisor == 0
// 3 == 0 -> FALSE
//
// The error block does not execute.
//
// ============================================================
//
// STEP 2: OVERFLOW CHECK
//
// dividend == -2147483648 && divisor == -1
//
// The first comparison is false.
// The complete condition is false.
//
// The overflow block does not execute.
//
// ============================================================
//
// STEP 3: DETERMINE THE SIGN
//
// isNegative = (20 < 0) != (3 < 0)
//
// false != false -> false
//
// isNegative = false
//
// The final result will be positive.
//
// ============================================================
//
// STEP 4: CONVERT TO POSITIVE MAGNITUDES
//
// positiveDividend = 20.abs() = 20
// positiveDivisor  = 3.abs()  = 3
//
// ============================================================
//
// OUTER ITERATION 1
//
// Check:
// positiveDividend >= positiveDivisor
// 20 >= 3 -> TRUE
//
// Initialize:
// value = 3
// multiple = 1
//
// INNER ITERATION 1:
//
// Check:
// positiveDividend >= (value << 1)
// 20 >= (3 << 1)
// 20 >= 6 -> TRUE
//
// Execute:
// value <<= 1
// value = 6
//
// multiple <<= 1
// multiple = 2
//
// Current values:
// positiveDividend = 20
// value = 6
// multiple = 2
//
// INNER ITERATION 2:
//
// Check:
// 20 >= (6 << 1)
// 20 >= 12 -> TRUE
//
// Execute:
// value = 12
// multiple = 4
//
// Current values:
// positiveDividend = 20
// value = 12
// multiple = 4
//
// INNER ITERATION 3:
//
// Check:
// 20 >= (12 << 1)
// 20 >= 24 -> FALSE
//
// The inner loop stops.
//
// IMPORTANT:
// value remains 12.
// multiple remains 4.
//
// SUBTRACT:
//
// positiveDividend -= value
// positiveDividend = 20 - 12 = 8
//
// UPDATE QUOTIENT:
//
// quotient += multiple
// quotient = 0 + 4 = 4
//
// End of outer iteration 1.
//
// Current values:
// positiveDividend = 8
// quotient = 4
//
// ============================================================
//
// OUTER ITERATION 2
//
// Check:
// 8 >= 3 -> TRUE
//
// Reset:
// value = 3
// multiple = 1
//
// INNER ITERATION 1:
//
// Check:
// 8 >= (3 << 1)
// 8 >= 6 -> TRUE
//
// Execute:
// value = 6
// multiple = 2
//
// INNER ITERATION 2:
//
// Check:
// 8 >= (6 << 1)
// 8 >= 12 -> FALSE
//
// The inner loop stops.
//
// SUBTRACT:
//
// positiveDividend = 8 - 6 = 2
//
// UPDATE QUOTIENT:
//
// quotient = 4 + 2 = 6
//
// End of outer iteration 2.
//
// Current values:
// positiveDividend = 2
// quotient = 6
//
// ============================================================
//
// FINAL OUTER LOOP CHECK
//
// positiveDividend >= positiveDivisor
// 2 >= 3 -> FALSE
//
// The outer loop stops.
//
// ============================================================
//
// APPLY THE SIGN
//
// isNegative = false
//
// Return quotient = 6.
//
// FINAL ANSWER: 6
//
// REMAINDER: 2
//
// Verification:
// 3 + 3 + 3 + 3 + 3 + 3 = 18
// 20 - 18 = 2
//
// Therefore, the quotient is 6 and the remainder is 2.
//
// ============================================================
//
// CONCEPT SUMMARY
//
// 1. .abs()
//    Converts a number to its absolute value.
//
// 2. !=
//    Returns true when the two compared values differ.
//
// 3. << 1
//    Doubles the positive value using a bit shift.
//
// 4. value
//    Stores the current divisor multiple.
//
// 5. multiple
//    Stores how many original divisors that multiple represents.
//
// 6. positiveDividend
//    Starts as the absolute dividend and decreases as multiples
//    are subtracted. It represents the amount remaining.
//
// 7. positiveDivisor
//    Stores the divisor's absolute value and stays unchanged.
//
// 8. quotient
//    Stores the accumulated answer.
//
// 9. isNegative
//    Determines whether to return the positive or negative
//    quotient.
//
// ============================================================
//
// COMPLEXITY
//
// Time: O(log² n)
// Space: O(1)
//
// n is the absolute magnitude of the dividend.
//
// IMPORTANT:
// This algorithm assumes the signed 32-bit constraints required
// by LeetCode. Dart's native integer behavior differs by
// platform. The special overflow check implements LeetCode's
// required behavior for MIN_VALUE divided by -1.
//
// ============================================================
