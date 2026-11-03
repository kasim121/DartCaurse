// ============================================================
// FILE: string_palindrome.dart
// TOPIC: Strings, Loops, Two Pointers
// PROBLEM: Valid Palindrome
// DIFFICULTY: Easy
// ============================================================
//
// PROBLEM STATEMENT:
//
// Given a string, determine whether it is a palindrome.
//
// A palindrome reads the same forward and backward.
//
// INPUT:
// "madam"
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
// APPROACH 1: USING INBUILT reversed
// ============================================================
//
// LOGIC:
//
// 1. Convert the string into a list of characters.
// 2. Reverse the list using reversed.
// 3. Join the characters into a string.
// 4. Compare the original and reversed strings.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
//
// ============================================================
bool isPalindromeInbuilt(String text) {
  // Reverse the string using inbuilt methods.
  String reversed = text.split('').reversed.join('');
  // Compare original and reversed strings.
  return text == reversed;
}
// ============================================================
// APPROACH 2: USING A LOOP
// ============================================================
//
// LOGIC:
//
// 1. Create an empty string called reversed.
// 2. Start from the last character.
// 3. Append each character to reversed.
// 4. Compare original and reversed strings.
//
// TIME COMPLEXITY: O(n²) in typical Dart implementations,
// because repeated string concatenation can copy characters.
//
// SPACE COMPLEXITY: O(n)
//
// ============================================================
bool isPalindromeLoop(String text) {
  String reversed = '';
  // Start from the last character.
  for (int i = text.length - 1; i >= 0; i--) {
    reversed += text[i];
  }
  // Compare original and reversed strings.
  return text == reversed;
}
// ============================================================
// APPROACH 3: USING TWO POINTERS
// ============================================================
//
// LOGIC:
//
// 1. Initialize left pointer at index 0.
// 2. Initialize right pointer at the last index.
// 3. Compare characters at both positions.
// 4. If characters are different, return false.
// 5. If characters are equal, move both pointers.
// 6. Continue until pointers meet or cross.
// 7. If all characters match, return true.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(1) auxiliary space
//
// ============================================================
bool isPalindromeTwoPointers(String text) {
  int left = 0;
  int right = text.length - 1;
  while (left < right) {
    // Compare characters from both ends.
    if (text[left] != text[right]) {
      return false;
    }
    // Move pointers toward the center.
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
  print('Inbuilt: ${isPalindromeInbuilt(text1)}');
  print('Loop: ${isPalindromeLoop(text1)}');
  print('Two Pointers: ${isPalindromeTwoPointers(text1)}');
  // ----------------------------------------------------------
  // Example 2: Not a palindrome
  String text2 = 'hello';
  print('\nInput: $text2');
  print('Inbuilt: ${isPalindromeInbuilt(text2)}');
  print('Loop: ${isPalindromeLoop(text2)}');
  print('Two Pointers: ${isPalindromeTwoPointers(text2)}');
  // ----------------------------------------------------------
  // Example 3: Palindrome
  String text3 = 'level';
  print('\nInput: $text3');
  print('Two Pointers: ${isPalindromeTwoPointers(text3)}');
  // ----------------------------------------------------------
  // Example 4: Single character
  String text4 = 'a';
  print('\nInput: $text4');
  print('Two Pointers: ${isPalindromeTwoPointers(text4)}');
  // ----------------------------------------------------------
  // Example 5: Empty string
  String text5 = '';
  print('\nInput: "$text5"');
  print('Two Pointers: ${isPalindromeTwoPointers(text5)}');
}
// ============================================================
// COMPLETE TRACE: TWO-POINTER APPROACH
// ============================================================
//
// INPUT:
//
// text = "madam"
//
// ------------------------------------------------------------
// STEP 1: STRING INDEXING
//
// text = "madam"
//
// Character:
//
// m -> index 0
// a -> index 1
// d -> index 2
// a -> index 3
// m -> index 4
//
// Length = 5
//
// ------------------------------------------------------------
// STEP 2: INITIALIZATION
//
// left = 0
// right = text.length - 1
//
// right = 5 - 1
// right = 4
//
// Initial values:
//
// left = 0
// right = 4
//
// ------------------------------------------------------------
// ITERATION 1:
//
// Condition:
//
// left < right
// 0 < 4 -> true
//
// Compare:
//
// text[left]  = 'm'
// text[right] = 'm'
//
// Are they equal?
//
// 'm' == 'm' -> true
//
// Move pointers:
//
// left++;
// right--;
//
// left = 1
// right = 3
//
// ------------------------------------------------------------
// ITERATION 2:
//
// Condition:
//
// left < right
// 1 < 3 -> true
//
// Compare:
//
// text[left]  = 'a'
// text[right] = 'a'
//
// Are they equal?
//
// 'a' == 'a' -> true
//
// Move pointers:
//
// left = 2
// right = 2
//
// ------------------------------------------------------------
// ITERATION 3:
//
// Condition:
//
// left < right
// 2 < 2 -> false
//
// Loop terminates.
//
// All character pairs matched.
//
// Therefore:
//
// return true;
//
// ------------------------------------------------------------
// FINAL OUTPUT:
//
// true
//
// ============================================================
// COMPLETE TRACE: NON-PALINDROME
// ============================================================
//
// INPUT:
//
// text = "hello"
//
// Character:
//
// h -> index 0
// e -> index 1
// l -> index 2
// l -> index 3
// o -> index 4
//
// INITIALIZATION:
//
// left = 0
// right = 4
//
// ------------------------------------------------------------
// ITERATION 1:
//
// Condition:
//
// 0 < 4 -> true
//
// Compare:
//
// text[0] = 'h'
// text[4] = 'o'
//
// Are they equal?
//
// 'h' == 'o' -> false
//
// Therefore:
//
// return false;
//
// The function terminates immediately.
//
// No further comparisons are required.
//
// ------------------------------------------------------------
// FINAL OUTPUT:
//
// false
//
// ============================================================
// UNDERSTANDING IMPORTANT EXPRESSIONS
// ============================================================
//
// 1. text.split('')
//
// Converts a string into a list of characters.
//
// Example:
//
// "madam".split('')
//
// Result:
//
// ['m', 'a', 'd', 'a', 'm']
//
// ------------------------------------------------------------
//
// 2. reversed
//
// Returns elements in reverse order as an Iterable.
//
// Example:
//
// ['m', 'a', 'd', 'a', 'm'].reversed
//
// Result:
//
// m, a, d, a, m
//
// ------------------------------------------------------------
//
// 3. join('')
//
// Combines list elements into a single string.
//
// Example:
//
// ['m', 'a', 'd', 'a', 'm'].join('')
//
// Result:
//
// "madam"
//
// ------------------------------------------------------------
//
// 4. text.length - 1
//
// Finds the last index of a string.
//
// Example:
//
// text = "madam"
//
// Length = 5
// Last index = 5 - 1 = 4
//
// ------------------------------------------------------------
//
// 5. text[left] != text[right]
//
// Checks whether the characters at both positions
// are different.
//
// If they are different:
//
// return false;
//
// ------------------------------------------------------------
//
// 6. left++
//
// Moves the left pointer one position forward.
//
// ------------------------------------------------------------
//
// 7. right--
//
// Moves the right pointer one position backward.
//
// ------------------------------------------------------------
//
// 8. while (left < right)
//
// Continues comparing characters until the pointers
// meet or cross.
//
// When left >= right, the loop terminates.
//
// ============================================================
// EDGE CASES
// ============================================================
//
// Input: "madam"
// Output: true
//
// Input: "level"
// Output: true
//
// Input: "hello"
// Output: false
//
// Input: "a"
// Output: true
//
// Input: ""
// Output: true
//
// Input: "aa"
// Output: true
//
// Input: "ab"
// Output: false
//
// Input: "abba"
// Output: true
//
// Input: "abc"
// Output: false
//
// ============================================================
// KEY POINTS TO REMEMBER
// ============================================================
//
// 1. A palindrome reads the same forward and backward.
//
// 2. reversed reverses the character sequence.
//
// 3. join('') combines characters without spaces.
//
// 4. A loop can manually build the reversed string.
//
// 5. Two pointers compare characters from opposite ends.
//
// 6. If any character pair does not match, return false.
//
// 7. If all pairs match, return true.
//
// 8. A single character is always a palindrome.
//
// 9. An empty string is also considered a palindrome.
//
// 10. Two pointers avoid creating an additional string.
//
// ============================================================
// TIME AND SPACE COMPLEXITY
// ============================================================
//
// APPROACH 1: INBUILT reversed
//
// Time Complexity:  O(n)
// Space Complexity: O(n)
//
// APPROACH 2: LOOP
//
// Time Complexity:  O(n²) due to repeated concatenation
// Space Complexity: O(n)
//
// APPROACH 3: TWO POINTERS
//
// Time Complexity:  O(n)
// Space Complexity: O(1) auxiliary space
//
// n = length of the input string.
//
// ============================================================
// IMPORTANT INTERVIEW POINTS
// ============================================================
//
// Q1. Which approach is most efficient?
//
// Two-pointer approach because it uses O(1) auxiliary
// space and O(n) time.
//
// Q2. Why do we use left < right?
//
// Because we only need to compare characters until
// both pointers meet or cross.
//
// Q3. Why return false immediately?
//
// One mismatched character pair is sufficient to
// prove that the string is not a palindrome.
//
// Q4. Why does an empty string return true?
//
// Because there are no characters that violate
// the palindrome condition.
//
// Q5. Can we solve this without reversing the string?
//
// Yes. Use two pointers to compare characters
// directly from opposite ends.
//
// ============================================================