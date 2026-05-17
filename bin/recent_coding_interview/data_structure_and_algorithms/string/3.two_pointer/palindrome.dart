// File: palindrome_interview.dart

// ============================================================
// 🎯 PROBLEM:
// Check if a string is a palindrome.
//
// Example:
// Input  : "madam"
// Output : true
// ============================================================

void main() {

  List<String> tests = [
    "madam",
    "hello",
    "racecar",
    "abba",
    "a",
    ""
  ];

  for (String s in tests) {

    print("Input      : $s");

    print("Brute      : ${isPalindromeBrute(s)}");

    print("Better     : ${isPalindromeBetter(s)}");

    print("Optimized  : ${isPalindromeOptimized(s)}");

    print("--------------------------------");
  }
}

///////////////////////////////////////////////////////////////
// 🔴 1. BRUTE FORCE → O(n²)
//
// Reverse string manually using +
// Creates new string repeatedly
///////////////////////////////////////////////////////////////

bool isPalindromeBrute(String s) {

  String rev = "";

  for (int i = s.length - 1; i >= 0; i--) {

    rev += s[i];
  }

  return s == rev;
}

///////////////////////////////////////////////////////////////
// 🟡 2. BETTER → O(n)
//
// Uses built-in methods:
// split + reversed + join
///////////////////////////////////////////////////////////////

bool isPalindromeBetter(String s) {

  String rev = s.split("").reversed.join();

  return s == rev;
}

///////////////////////////////////////////////////////////////
// 🟢 3. OPTIMIZED → O(n)
//
// Two Pointer Approach
// Space: O(1)
///////////////////////////////////////////////////////////////

bool isPalindromeOptimized(String s) {

  int left = 0;

  int right = s.length - 1;

  while (left < right) {

    // Compare both characters
    if (s[left] != s[right]) {
      return false;
    }

    left++;

    right--;
  }

  return true;
}