```dart
// ============================================================
// FILE: sum_of_digits.dart
// TOPIC: Math, Loops, Modulo, Integer Division
// PROBLEM: Find the Sum of Digits of an Integer
// ============================================================
//
// PROBLEM STATEMENT:
// Given an integer, calculate the sum of its digits.
//
// Example:
// Input:  1234
// Output: 10
//
// Explanation:
// 1 + 2 + 3 + 4 = 10
//
// Input:  567
// Output: 18
//
// Explanation:
// 5 + 6 + 7 = 18
//
// Input:  908
// Output: 17
//
// Explanation:
// 9 + 0 + 8 = 17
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
// 2. Add the digit to sum.
// 3. Remove the last digit using ~/ 10.
// 4. Repeat until the number becomes zero.
//
// FORMULAS:
// lastDigit = number % 10
// sum = sum + lastDigit
// number = number ~/ 10
//
// TIME COMPLEXITY: O(d)
// SPACE COMPLEXITY: O(1)
//
// d = number of digits in the input.
//
// ============================================================

int sumOfDigits(int number) {
  // Handle negative numbers by using their absolute value.
  number = number.abs();

  // Stores the total sum of digits.
  int sum = 0;

  while (number != 0) {
    // Extract the last digit.
    int lastDigit = number % 10;

    // Add the extracted digit to the total.
    sum += lastDigit;

    // Remove the last digit.
    number = number ~/ 10;
  }

  return sum;
}

// ============================================================
// APPROACH 2: USING A FOR LOOP
// ============================================================
//
// The logic is the same, but a for loop combines initialization,
// condition checking, and updating in one statement.
//
// ============================================================

int sumOfDigitsForLoop(int number) {
  number = number.abs();

  int sum = 0;

  for (; number != 0; number = number ~/ 10) {
    int lastDigit = number % 10;
    sum += lastDigit;
  }

  return sum;
}

// ============================================================
// MAIN FUNCTION
// ============================================================

void main() {
  int number = 1234;

  print("Original number: $number");
  print("While loop: ${sumOfDigits(number)}");
  print("For loop: ${sumOfDigitsForLoop(number)}");

  print("Sum of 567: ${sumOfDigits(567)}");
  print("Sum of 908: ${sumOfDigits(908)}");
  print("Sum of -123: ${sumOfDigits(-123)}");
  print("Sum of 0: ${sumOfDigits(0)}");
}

// ============================================================
// COMPLETE TRACE: sumOfDigits(1234)
// ============================================================
//
// INITIALIZATION:
//
// number = 1234
// sum = 0
//
// ------------------------------------------------------------
// ITERATION 1:
//
// lastDigit = number % 10
// lastDigit = 1234 % 10 = 4
//
// sum = sum + lastDigit
// sum = 0 + 4 = 4
//
// number = number ~/ 10
// number = 1234 ~/ 10 = 123
//
// State:
// number = 123
// sum = 4
//
// ------------------------------------------------------------
// ITERATION 2:
//
// lastDigit = 123 % 10 = 3
//
// sum = 4 + 3 = 7
//
// number = 123 ~/ 10 = 12
//
// State:
// number = 12
// sum = 7
//
// ------------------------------------------------------------
// ITERATION 3:
//
// lastDigit = 12 % 10 = 2
//
// sum = 7 + 2 = 9
//
// number = 12 ~/ 10 = 1
//
// State:
// number = 1
// sum = 9
//
// ------------------------------------------------------------
// ITERATION 4:
//
// lastDigit = 1 % 10 = 1
//
// sum = 9 + 1 = 10
//
// number = 1 ~/ 10 = 0
//
// State:
// number = 0
// sum = 10
//
// ------------------------------------------------------------
// LOOP ENDS:
//
// Condition:
// number != 0
//
// 0 != 0 → false
//
// Return:
// 10
//
// ============================================================
// WHY DOES % 10 EXTRACT THE LAST DIGIT?
// ============================================================
//
// Example:
// 1234 % 10 = 4
//
// Dividing 1234 by 10 leaves a remainder of 4.
//
// Therefore, % 10 extracts the last digit.
//
// More examples:
// 567 % 10 = 7
// 90 % 10 = 0
// 12 % 10 = 2
//
// ============================================================
// WHY DOES ~/ 10 REMOVE THE LAST DIGIT?
// ============================================================
//
// Example:
// 1234 ~/ 10 = 123
//
// Integer division removes the fractional part.
//
// Therefore, the last digit is removed.
//
// More examples:
// 567 ~/ 10 = 56
// 90 ~/ 10 = 9
// 12 ~/ 10 = 1
//
// ============================================================
// EDGE CASES
// ============================================================
//
// Input: 1234  -> Output: 10
// Input: 567   -> Output: 18
// Input: 908   -> Output: 17
// Input: 1000  -> Output: 1
// Input: 7     -> Output: 7
// Input: 0     -> Output: 0
// Input: -123  -> Output: 6
//
// ============================================================
// KEY POINTS TO REMEMBER
// ============================================================
//
// 1. % 10 extracts the last digit.
// 2. ~/ 10 removes the last digit.
// 3. sum += lastDigit adds the digit to the total.
// 4. The loop stops when number becomes zero.
// 5. number.abs() allows negative inputs to be handled.
// 6. Time complexity: O(d).
// 7. Space complexity: O(1).
//
// d = number of digits in the input.
//
// ============================================================
```
