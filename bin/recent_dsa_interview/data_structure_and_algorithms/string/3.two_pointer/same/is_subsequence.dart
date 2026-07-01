// File: is_subsequence_interview.dart

// ============================================================
// IS SUBSEQUENCE
// ============================================================
//
// Problem:
// Given two strings s and t, return true if s is a subsequence of t.
//
// A subsequence is formed by deleting some (or no) characters
// from another string without changing the order of the remaining
// characters.
//
// Example 1:
// Input : s = "abc", t = "ahbgdc"
// Output: true
//
// Example 2:
// Input : s = "axc", t = "ahbgdc"
// Output: false
//
// ============================================================
// UNDERSTANDING SEQUENCE vs SUBSEQUENCE
// ============================================================
//
// Sequence:
// Characters appear in the same order and are contiguous
// (no gaps).
//
// Example:
// String : "abcdef"
//
// Valid Sequences:
// "abc"
// "bcd"
// "def"
//
// Invalid Sequences:
// "ace"
// "adf"
//
// ------------------------------------------------------------
//
// Subsequence:
// Characters appear in the same order, but they do NOT have to
// be contiguous. Characters may be skipped.
//
// Example:
// String : "abcdef"
//
// Valid Subsequences:
// "abc"
// "ace"
// "adf"
// "a"
// ""
//
// Invalid Subsequences:
// "aec"   // Wrong order
// "fa"    // Wrong order
//
// ------------------------------------------------------------
//
// Example:
//
// s = "ace"
// t = "abcdef"
//
// a → c → e
//
// Result:
// true
//
// ------------------------------------------------------------
//
// Example:
//
// s = "aec"
// t = "abcdef"
//
// Need:
// a → e → c
//
// But c comes before e.
//
// Result:
// false
//
// ============================================================
// APPROACHES
// ============================================================
//
// 1. Brute Force
// 2. Better (Using indexOf)
// 3. Optimal (Same Direction Two Pointers)
//
// ============================================================

void main() {
  List<Map<String, String>> testCases = [
    {"s": "abc", "t": "ahbgdc"},
    {"s": "axc", "t": "ahbgdc"},
    {"s": "", "t": "abc"},
    {"s": "ace", "t": "abcdef"},
    {"s": "aec", "t": "abcdef"},
  ];

  for (var test in testCases) {
    String s = test["s"]!;
    String t = test["t"]!;

    print("s = \"$s\"");
    print("t = \"$t\"");

    print("Brute    : ${isSubsequenceBrute(s, t)}");
    print("Better   : ${isSubsequenceBetter(s, t)}");
    print("Optimal  : ${isSubsequenceOptimal(s, t)}");

    print("----------------------------------------");
  }
}

// ============================================================
// 1. BRUTE FORCE
// ============================================================
//
// Pattern:
// Nested Traversal
//
// Why this approach?
// - Easy to understand.
// - Searches for each character manually.
// - Good starting point in interviews.
//
// Why is it not better?
// - Repeatedly scans the remaining string.
// - Inefficient for large inputs.
//
// Time Complexity : O(n²)
// Space Complexity: O(1)
// ============================================================

bool isSubsequenceBrute(String s, String t) {
  int position = 0;

  for (int i = 0; i < s.length; i++) {
    bool found = false;

    while (position < t.length) {
      if (s[i] == t[position]) {
        found = true;
        position++;
        break;
      }

      position++;
    }

    if (!found) {
      return false;
    }
  }

  return true;
}

// ============================================================
// 2. BETTER
// ============================================================
//
// Pattern:
// Library Functions
//
// Why this approach?
// - Uses Dart's built-in indexOf().
// - Short and readable.
// - Easier than manual searching.
//
// Why is it not optimal?
// - indexOf() performs searching internally.
// - Less control over the algorithm.
//
// Time Complexity : O(n)
// Space Complexity: O(1)
// ============================================================

bool isSubsequenceBetter(String s, String t) {
  int start = 0;

  for (int i = 0; i < s.length; i++) {
    int index = t.indexOf(s[i], start);

    if (index == -1) {
      return false;
    }

    start = index + 1;
  }

  return true;
}

// ============================================================
// 3. OPTIMAL
// ============================================================
//
// Pattern:
// Same Direction Two Pointers
//
// Visualization:
//
// s : a  b  c
//     ↑
//
// t : a  h  b  g  d  c
//     ↑
//
// Both pointers move from left to right.
//
// Why this approach?
// - Traverse both strings only once.
// - Compare current characters.
// - Move both pointers forward efficiently.
//
// Why is it considered optimal?
// - Single traversal.
// - Constant extra space.
// - Standard interview solution.
//
// Time Complexity : O(n)
// Space Complexity: O(1)
// ============================================================

bool isSubsequenceOptimal(String s, String t) {
  int i = 0;
  int j = 0;

  while (i < s.length && j < t.length) {
    if (s[i] == t[j]) {
      i++;
    }

    j++;
  }

  return i == s.length;
}