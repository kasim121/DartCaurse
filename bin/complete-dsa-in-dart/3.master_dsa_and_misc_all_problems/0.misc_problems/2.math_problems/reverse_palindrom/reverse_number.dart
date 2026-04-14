// File: reverse_number_interview.dart

// PATTERN:
// 1. Brute Force → String conversion
// 2. Better → StringBuffer
// 3. Optimal → Math (Digit Extraction) ⭐

// PROBLEM:
// Reverse a number.
//
// Example:
// 2345 → 5432

void main() {
  int num = 2345;

  print("Number: $num");
  print("Brute (String)   → ${reverseBrute(num)}");
  print("Better (Buffer)  → ${reverseBetter(num)}");
  print("Optimal (Math)   → ${reverseOptimal(num)}");
}

// ============================================================
// 🎯 INTERVIEW FLOW
// ============================================================

// 1️⃣ Brute:
// "Convert number to string and reverse"

// 2️⃣ Better:
// "Use StringBuffer for efficient string handling"

// 3️⃣ Optimal ⭐:
// "Use digit extraction using % and /"


// ============================================================
// 1️⃣ BRUTE FORCE (STRING)
// Time: O(n)
// ============================================================

int reverseBrute(int num) {
  String s = num.toString();
  String rev = s.split("").reversed.join();
  return int.parse(rev);
}


// ============================================================
// 2️⃣ BETTER (STRINGBUFFER)
// Time: O(n)
// ============================================================

int reverseBetter(int num) {
  String s = num.toString();
  StringBuffer sb = StringBuffer();

  for (int i = s.length - 1; i >= 0; i--) {
    sb.write(s[i]);
  }

  return int.parse(sb.toString());
}


// ============================================================
// 3️⃣ OPTIMAL ⭐ (MATH)
// Time: O(d)

// ✅ O(d) = time proportional to number of digits
// ⭐ Equivalent to O(log n)
// ============================================================

int reverseOptimal(int num) {
  int rev = 0;

  while (num > 0) {
    int rem = num % 10;
    rev = rev * 10 + rem;
    num ~/= 10;
  }

  return rev;
}