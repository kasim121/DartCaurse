```dart
// ============================================================
// FILE: reverse_digits.dart
// TOPIC: Math, Loops, Modulo, Integer Division
// PROBLEM: Reverse the Digits of an Integer
// ============================================================
//
// PROBLEM STATEMENT:
// Given an integer, reverse its digits.
//
// Example:
// Input:  1234
// Output: 4321
//
// Input:  -567
// Output: -765
//
// Input:  1200
// Output: 21
//
// Input:  7
// Output: 7
//
// ============================================================
// IMPORTANT OPERATORS
// ============================================================
//
// %  (Modulo):
// Returns the remainder.
//
// Example:
// 1234 % 10 = 4
//
// ~/ (Integer division):
// Divides and discards the fractional part.
//
// Example:
// 1234 ~/ 10 = 123
//
// ============================================================
// APPROACH 1: USING A WHILE LOOP
// ============================================================
//
// LOGIC:
// 1. Extract the last digit using % 10.
// 2. Append the digit to the reversed number.
// 3. Remove the last digit using ~/ 10.
// 4. Repeat until the number becomes zero.
//
// FORMULA:
// lastDigit = number % 10
// reversed = reversed * 10 + lastDigit
// number = number ~/ 10
//
// TIME COMPLEXITY: O(d)
// SPACE COMPLEXITY: O(1)
//
// d = number of digits in the input.
//
// ============================================================

int reverseDigits(int number) {
  int reversed = 0;

  while (number != 0) {
    // Extract the last digit.
    int lastDigit = number % 10;

    // Shift existing digits left and append the last digit.
    reversed = reversed * 10 + lastDigit;

    // Remove the last digit from the original number.
    number = number ~/ 10;
  }

  return reversed;
}

// ============================================================
// APPROACH 2: HANDLE NEGATIVE NUMBERS EXPLICITLY
// ============================================================
//
// LOGIC:
// 1. Remember whether the original number is negative.
// 2. Work with its absolute value.
// 3. Reverse the digits.
// 4. Restore the negative sign if required.
//
// This version makes the sign handling explicit.
//
// NOTE:
// Very large integers may overflow in fixed-width integer
// environments. This basic solution does not check overflow.

int reverseDigitsWithSign(int number) {
  bool isNegative = number < 0;

  // Convert the number to a non-negative magnitude.
  int remaining = number.abs();

  int reversed = 0;

  while (remaining != 0) {
    // Get the last digit.
    int lastDigit = remaining % 10;

    // Add the digit to the reversed number.
    reversed = reversed * 10 + lastDigit;

    // Remove the last digit.
    remaining = remaining ~/ 10;
  }

  // Restore the original sign.
  return isNegative ? -reversed : reversed;
}

// ============================================================
// MAIN FUNCTION
// ============================================================

void main() {
  int number = 1234;

  print("Original number: $number");
  print("Reversed: ${reverseDigits(number)}");

  print("Negative number: ${reverseDigitsWithSign(-567)}");
  print("Number with trailing zeros: ${reverseDigits(1200)}");
}

// ============================================================
// COMPLETE TRACE: reverseDigits(1234)
// ============================================================
//
// INITIALIZATION:
// number = 1234
// reversed = 0
//
// ------------------------------------------------------------
// ITERATION 1:
//
// lastDigit = number % 10
// lastDigit = 1234 % 10 = 4
//
// reversed = reversed * 10 + lastDigit
// reversed = 0 * 10 + 4 = 4
//
// number = number ~/ 10
// number = 1234 ~/ 10 = 123
//
// State:
// number = 123
// reversed = 4
//
// ------------------------------------------------------------
// ITERATION 2:
//
// lastDigit = 123 % 10 = 3
//
// reversed = 4 * 10 + 3 = 43
//
// number = 123 ~/ 10 = 12
//
// State:
// number = 12
// reversed = 43
//
// ------------------------------------------------------------
// ITERATION 3:
//
// lastDigit = 12 % 10 = 2
//
// reversed = 43 * 10 + 2 = 432
//
// number = 12 ~/ 10 = 1
//
// State:
// number = 1
// reversed = 432
//
// ------------------------------------------------------------
// ITERATION 4:
//
// lastDigit = 1 % 10 = 1
//
// reversed = 432 * 10 + 1 = 4321
//
// number = 1 ~/ 10 = 0
//
// State:
// number = 0
// reversed = 4321
//
// ------------------------------------------------------------
// LOOP ENDS:
//
// Condition: number != 0
// 0 != 0 → false
//
// Return:
// 4321
//
// ============================================================
// WHY DOES reversed * 10 WORK?
// ============================================================
//
// Suppose:
// reversed = 43
// lastDigit = 2
//
// Multiplying by 10 shifts 43 one digit to the left:
//
// 43 * 10 = 430
//
// Adding 2 gives:
//
// 430 + 2 = 432
//
// Therefore:
// reversed = reversed * 10 + lastDigit
//
// This appends the extracted digit to the end of reversed.
//
// ============================================================
// EDGE CASES
// ============================================================
//
// Input:  1234  -> Output: 4321
// Input:  -567  -> Output: -765
// Input:  1200  -> Output: 21
// Input:  7     -> Output: 7
// Input:  0     -> Output: 0
// Input:  -120  -> Output: -21
//
// ============================================================
// KEY POINTS TO REMEMBER
// ============================================================
//
// 1. % 10 extracts the last digit.
// 2. ~/ 10 removes the last digit.
// 3. reversed * 10 shifts digits left.
// 4. Adding lastDigit appends the extracted digit.
// 5. The loop stops when the remaining number becomes zero.
// 6. Time complexity: O(d).
// 7. Space complexity: O(1).
//
// d = number of digits in the input.
//
// ============================================================
```
