// File: sum_of_digits_interview.dart

// PATTERN:
// 1. Brute Force → String conversion
// 2. Better → StringBuffer (optional)
// 3. Optimal → Math (Digit Extraction) ⭐

// PROBLEM:
// Find the sum of digits of a number.
//
// Example:
// 1234 → 1+2+3+4 = 10

void main() {
  int num = 1234;

  print("Number: $num");
  print("Brute (String)   → ${sumBrute(num)}");
  print("Better (Buffer)  → ${sumBetter(num)}");
  print("Optimal (Math)   → ${sumOptimal(num)}");
}

// ============================================================
// 🎯 INTERVIEW FLOW
// ============================================================

// 1️⃣ Brute:
// "Convert number to string and process digits"

// 2️⃣ Better:
// "Use StringBuffer (less common here)"

// 3️⃣ Optimal ⭐:
// "Use modulo and division to extract digits"


// ============================================================
// 1️⃣ BRUTE FORCE (STRING)
// Time: O(d)
// ============================================================

int sumBrute(int num) {
  int sum = 0;

  for (var digit in num.toString().split("")) {
    sum += int.parse(digit);
  }

  return sum;
}


// ============================================================
// 2️⃣ BETTER (STRINGBUFFER)
// Time: O(d)
// ============================================================

int sumBetter(int num) {
  String s = num.toString();
  StringBuffer sb = StringBuffer(s);

  int sum = 0;

  for (int i = 0; i < sb.length; i++) {
    sum += int.parse(sb.toString()[i]);
  }

  return sum;
}


// ============================================================
// 3️⃣ OPTIMAL ⭐ (MATH)
// Time: O(d) = O(log n)
// ============================================================

int sumOptimal(int num) {
  int sum = 0;

  while (num > 0) {
    sum += num % 10; // extract last digit
    num ~/= 10;      // remove last digit
  }

  return sum;
}