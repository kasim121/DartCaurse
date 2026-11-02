
// ============================================================
// FILE: integer_palindrome.dart
// TOPIC: Number, Loops, Modulo
// DIFFICULTY: Easy
// ============================================================

// PROBLEM STATEMENT:
//
// Given an integer, determine whether it is a palindrome.
// A palindrome reads the same forward and backward.
//
// INPUT:
// 121
//
// OUTPUT:
// true
//
// EXPLANATION:
// Reverse of 121 is 121.
// Original number == Reversed number.
// Therefore, it is a palindrome.
//
// APPROACH 1: REVERSE THE NUMBER
// TIME COMPLEXITY: O(d)
// SPACE COMPLEXITY: O(1)
// d = Number of digits
// ============================================================

bool isPalindrome(int number) {
  if (number < 0) {
    return false;
  }

  int original = number;
  int reversed = 0;

  while (number > 0) {
    int digit = number % 10;

    reversed = reversed * 10 + digit;

    number ~/= 10;
  }

  return original == reversed;
}

// ============================================================
// MAIN FUNCTION
// ============================================================

void main() {
  // Example 1: Palindrome
  int number1 = 121;

  print('Input: $number1');
  print('Output: ${isPalindrome(number1)}');
  // Output: true

  // Example 2: Not a palindrome
  int number2 = 123;

  print('\nInput: $number2');
  print('Output: ${isPalindrome(number2)}');
  // Output: false

  // Example 3: Single digit
  int number3 = 7;

  print('\nInput: $number3');
  print('Output: ${isPalindrome(number3)}');
  // Output: true

  // Example 4: Zero
  int number4 = 0;

  print('\nInput: $number4');
  print('Output: ${isPalindrome(number4)}');
  // Output: true

  // Example 5: Negative number
  int number5 = -121;

  print('\nInput: $number5');
  print('Output: ${isPalindrome(number5)}');
  // Output: false
}

// ============================================================
// EXPECTED OUTPUT:
//
// Input: 121
// Output: true
//
// Input: 123
// Output: false
//
// Input: 7
// Output: true
//
// Input: 0
// Output: true
//
// Input: -121
// Output: false
//
// ============================================================
// IMPORTANT INTERVIEW POINTS
// ============================================================
//
// 1. % 10 extracts the last digit.
// 2. ~/ 10 removes the last digit.
// 3. reversed * 10 + digit builds the reversed number.
// 4. Negative numbers are not palindromes.
// 5. The approach uses O(1) auxiliary space.
// ============================================================
