// File: palindrome.dart
// PATTERN: Two-Pointer Pattern
//
// PROBLEM:
// Check if a string is a palindrome.
//
// Example:
// Input:  "madam"
// Output: true

void main() {
  print(isPalindromeBruteForce("madam"));   // true
  print(isPalindromeOptimized("hello"));    // false
}

// --------------------------------------------------------------
// BRUTE FORCE (Reverse string & compare)
// Time Complexity: O(n)
// --------------------------------------------------------------
bool isPalindromeBruteForce(String s) {
  String rev = "";
  for (int i = s.length - 1; i >= 0; i--) {
    rev += s[i];
  }
  return s == rev;
}

// --------------------------------------------------------------
// OPTIMIZED (Two-pointer pattern)
// Time Complexity: O(n)
// --------------------------------------------------------------
bool isPalindromeOptimized(String s) {
  int left = 0, right = s.length - 1;

  while (left < right) {
    if (s[left] != s[right]) return false;
    left++;
    right--;
  }
  return true;
}
