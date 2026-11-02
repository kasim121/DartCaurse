// ============================================================
// FILE: string_palindrome.dart
// TOPIC: String, Two Pointers
// DIFFICULTY: Easy
// ============================================================

// PROBLEM STATEMENT:
//
// Given a string, determine whether it is a palindrome.
// A palindrome reads the same forward and backward.
//
// INPUT:
// madam
//
// OUTPUT:
// true
//
// EXPLANATION:
//
// Reverse of "madam" is "madam".
// Original string == Reversed string.
// Therefore, it is a palindrome.
//
// ============================================================
// APPROACH 1: REVERSE THE STRING
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
// ============================================================

bool isStringPalindrome(String text) {
  String reversed = text.split('').reversed.join('');

  return text == reversed;
}

// ============================================================
// APPROACH 2: TWO POINTERS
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
  // Example 1: Palindrome
  String text1 = 'madam';

  print('Input: $text1');
  print('Output: ${isStringPalindrome(text1)}');
  // Output: true

  // Example 2: Not a palindrome
  String text2 = 'hello';

  print('\nInput: $text2');
  print('Output: ${isStringPalindrome(text2)}');
  // Output: false

  // Example 3: Two-pointer approach
  String text3 = 'level';

  print('\nInput: $text3');
  print('Output: ${isPalindromeTwoPointers(text3)}');
  // Output: true

  // Example 4: Single character
  String text4 = 'a';

  print('\nInput: $text4');
  print('Output: ${isPalindromeTwoPointers(text4)}');
  // Output: true

  // Example 5: Empty string
  String text5 = '';

  print('\nInput: "$text5"');
  print('Output: ${isPalindromeTwoPointers(text5)}');
  // Output: true
}

// ============================================================
// EXPECTED OUTPUT:
//
// Input: madam
// Output: true
//
// Input: hello
// Output: false
//
// Input: level
// Output: true
//
// Input: a
// Output: true
//
// Input: ""
// Output: true
//
// ============================================================
// IMPORTANT INTERVIEW POINTS
// ============================================================
//
// 1. split('') converts a string into a list of characters.
// 2. reversed reverses the character sequence.
// 3. join('') combines characters into a string.
// 4. Two pointers compare characters from both ends.
// 5. The two-pointer approach uses O(1) auxiliary space
//    for indexing and comparison.
// 6. The reverse-string approach uses O(n) extra space.
// ============================================================
