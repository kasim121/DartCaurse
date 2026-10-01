// File: reverse_number_interview.dart

// PROBLEM:
// Reverse a number.
//
// Example:
// 2345 → 5432

void main() {

  int num = 2345;

  print("Number: $num");

  print("Brute Force → ${reverseBrute(num)}");

  print("Optimal     → ${reverseOptimal(num)}");
}

// ============================================================
// 1️⃣ BRUTE FORCE (String)
// Time: O(d)
// Space: O(d)
// ============================================================

int reverseBrute(int num) {

  // Convert number to string
  String s = num.toString();

  // Reverse string
  String rev = s.split("").reversed.join();

  // Convert back to int
  return int.parse(rev);
}

// ============================================================
// 2️⃣ OPTIMAL ⭐ (Math)
// Time: O(d) = O(log n)
// Space: O(1)
// ============================================================

int reverseOptimal(int num) {

  int rev = 0;

  while (num > 0) {

    // Extract last digit
    int rem = num % 10;

    // Build reversed number
    rev = rev * 10 + rem;

    // Remove last digit
    num ~/= 10;
  }

  return rev;
}