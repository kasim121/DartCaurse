
// ============================================================
// FILE: palindrom_check.dart
// TOPIC: Palindrome
// DIFFICULTY: Easy
// ============================================================

// DEFINITION:
//
// A palindrome is a number or string that reads the same
// forward and backward.
//
// Examples:
// 121   -> Palindrome
// 12321 -> Palindrome
// 123   -> Not a palindrome
// madam -> Palindrome
//
// ============================================================
// PROBLEM STATEMENT
// ============================================================
//
// Given a number, check whether it is a palindrome.
//
// INPUT:
// 121
//
// OUTPUT:
// true
//
// EXPLANATION:
//
// Reverse of 121 is 121.
// Original number == Reversed number.
// Therefore, it is a palindrome.
//
// ============================================================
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
// APPROACH 2: CHECK A STRING
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
// ============================================================

bool isStringPalindrome(String text) {
  String reversed = text.split('').reversed.join('');

  return text == reversed;
}

// ============================================================
// APPROACH 3: TWO POINTERS
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(1)
// ============================================================

bool isPalindromeTwoPointers(String text) {
  int left = 0;
  int right = text.length - 1;

  while (left < right) {
    if (text[left] != text[right]) {
      return false;
    }

    left++;
    right--;
  }

  return true;
}

// ============================================================
// MAIN FUNCTION
// ============================================================

void main() {
  // Example 1: Number palindrome
  int number1 = 121;

  print('Input: $number1');
  print('Output: ${isPalindrome(number1)}');
  // Output: true

  // Example 2: Number is not a palindrome
  int number2 = 123;

  print('\nInput: $number2');
  print('Output: ${isPalindrome(number2)}');
  // Output: false

  // Example 3: Zero
  int number3 = 0;

  print('\nInput: $number3');
  print('Output: ${isPalindrome(number3)}');
  // Output: true

  // Example 4: String palindrome
  String text1 = 'madam';

  print('\nInput: $text1');
  print('Output: ${isStringPalindrome(text1)}');
  // Output: true

  // Example 5: Two-pointer approach
  String text2 = 'level';

  print('\nInput: $text2');
  print('Output: ${isPalindromeTwoPointers(text2)}');
  // Output: true

  // Example 6: String is not a palindrome
  String text3 = 'hello';

  print('\nInput: $text3');
  print('Output: ${isPalindromeTwoPointers(text3)}');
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
// Input: 0
// Output: true
//
// Input: madam
// Output: true
//
// Input: level
// Output: true
//
// Input: hello
// Output: false
//
// ============================================================
// IMPORTANT INTERVIEW POINTS
// ============================================================
//
// 1. % 10 extracts the last digit.
// 2. ~/ 10 removes the last digit using integer division.
// 3. reversed * 10 + digit builds the reversed number.
// 4. Negative numbers are not considered palindromes here.
// 5. Two pointers compare characters from both ends.
// 6. The number-based approach uses O(1) auxiliary space.
// ============================================================
