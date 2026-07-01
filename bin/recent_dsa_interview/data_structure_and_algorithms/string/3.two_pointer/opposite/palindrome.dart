// File: palindrome_interview.dart

// ============================================================
// PALINDROME
// ============================================================
//
// Problem:
// Check whether a given string is a palindrome.
//
// A palindrome reads the same forward and backward.
//
// Example:
// Input  : "madam"
// Output : true
//
// Example:
// Input  : "hello"
// Output : false
//
// ============================================================
// APPROACHES
// ============================================================
//
// 1. Brute Force
// 2. Better (Built-in Methods)
// 3. Optimal (Two Pointers)
//
// ============================================================

void main() {
  List<String> testCases = [
    "madam",
    "hello",
    "racecar",
    "abba",
    "a",
    "",
  ];

  for (String input in testCases) {
    print("Input    : \"$input\"");

    print("Brute    : ${isPalindromeBrute(input)}");

    print("Better   : ${isPalindromeBetter(input)}");

    print("Optimal  : ${isPalindromeOptimal(input)}");

    print("--------------------------------");
  }
}

// ============================================================
// 1. BRUTE FORCE
// ============================================================
//
// Pattern:
// Reverse Traversal
//
// Why this approach?
// - Easy to understand.
// - Reverse the string manually.
// - Compare the original and reversed strings.
//
// Why is it not better?
// - Uses '+' for string concatenation.
// - Every concatenation creates a new string.
// - Inefficient for large inputs.
//
// Time Complexity : O(n²)
// Space Complexity: O(n)
// ============================================================

bool isPalindromeBrute(String s) {
  String reversed = "";

  for (int i = s.length - 1; i >= 0; i--) {
    reversed += s[i];
  }

  return s == reversed;
}

// ============================================================
// 2. BETTER
// ============================================================
//
// Pattern:
// Library Functions
//
// Why this approach?
// - Very short and readable.
// - Uses Dart built-in methods.
//
// Why is it not optimal?
// - Creates a reversed copy of the string.
// - Requires O(n) extra space.
//
// Time Complexity : O(n)
// Space Complexity: O(n)
// ============================================================

bool isPalindromeBetter(String s) {
  String reversed = s.split("").reversed.join();

  return s == reversed;
}

// ============================================================
// 3. OPTIMAL
// ============================================================
//
// Pattern:
// Two Pointers
//
// Why this approach?
// - Compare characters from both ends.
// - Stop immediately if a mismatch is found.
//
// Why is it considered optimal?
// - No reversed string is created.
// - Uses constant extra space.
// - Standard interview solution.
//
// Time Complexity : O(n)
// Space Complexity: O(1)
// ============================================================

bool isPalindromeOptimal(String s) {
  int left = 0;
  int right = s.length - 1;

  while (left < right) {
    if (s[left] != s[right]) {
      return false;
    }

    left++;
    right--;
  }

  return true;
}