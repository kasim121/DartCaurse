// File: palindrome_number_interview.dart

// PATTERN:
// 1. Brute Force → String
// 2. Better → Reverse full number
// 3. Optimal → Reverse HALF ⭐

// PROBLEM:
// Check if a number is palindrome.
//
// Example:
// 121 → true
// 123 → false

void main() {
  List<int> tests = [121, 123, 1221, 10, -121];

  for (int num in tests) {
    print("Number: $num");
    print("Brute   → ${isPalindromeBrute(num)}");
    print("Better  → ${isPalindromeBetter(num)}");
    print("Optimal → ${isPalindromeOptimal(num)}");
    print("---------------------------");
  }
}

// ============================================================
// 1️⃣ BRUTE FORCE (STRING)
// Time: O(d)
// ============================================================

bool isPalindromeBrute(int n) {
  if (n < 0) return false;

  String s = n.toString();
  String rev = s.split("").reversed.join();

  return s == rev;
}


// ============================================================
// 2️⃣ BETTER (FULL REVERSE - YOUR APPROACH)
// Time: O(d)
// ============================================================

bool isPalindromeBetter(int n) {
  if (n < 0) return false;

  int original = n;
  int reversed = 0;

  while (n > 0) {
    reversed = reversed * 10 + (n % 10);
    n ~/= 10;
  }

  return original == reversed;
}


// ============================================================
// 3️⃣ OPTIMAL ⭐ (REVERSE HALF ONLY)
// Time: O(d/2)
// ============================================================

bool isPalindromeOptimal(int n) {
  // negative or ends with 0 (but not 0 itself)
  if (n < 0 || (n % 10 == 0 && n != 0)) return false;

  int reversedHalf = 0;

  // build reversed half
  while (n > reversedHalf) {
    reversedHalf = reversedHalf * 10 + (n % 10);
    n ~/= 10;
  }

  // even digits OR odd digits case
  return n == reversedHalf || n == reversedHalf ~/ 10;
}