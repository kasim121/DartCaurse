// File: palindrome_interview.dart

// PATTERN:
// 1. Brute Force (Reverse + Compare)
// 2. Two Pointer (Opposite Direction) ⭐

// PROBLEM:
// Check if a string is a palindrome.
//
// Example:
// Input:  "madam"
// Output: true

void main() {
  List<String> tests = ["madam", "hello", "racecar", "a", "", "abba"];

  for (var s in tests) {
    print("Input        : $s");
    print("Brute Force  : ${isPalindromeBruteForce(s)}");
    print("Optimized    : ${isPalindromeOptimized(s)}");
    print("-----------------------------");
  }
}

// ============================================================
// 🎯 INTERVIEW FLOW (WHAT TO SAY)
// ============================================================

// 1️⃣ Understanding:
// "Palindrome means string reads same forward and backward."

// 2️⃣ Brute Force:
// "Reverse string and compare → O(n)"

// 3️⃣ Optimal ⭐:
// "Use two pointers from both ends → O(n), O(1) space"


// ============================================================
// 1️⃣ BRUTE FORCE
// Pattern: String Traversal (Reverse)
// Time: O(n)
// ============================================================

bool isPalindromeBruteForce(String s) {
  String rev = "";

  for (int i = s.length - 1; i >= 0; i--) {
    rev += s[i];
  }

  return s == rev;
}


// ============================================================
// 2️⃣ OPTIMAL ⭐
// Pattern: Two Pointer (Opposite Direction)
// Time: O(n)
// Space: O(1)
// ============================================================

bool isPalindromeOptimized(String s) {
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