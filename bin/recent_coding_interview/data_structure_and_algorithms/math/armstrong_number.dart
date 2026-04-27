// File: armstrong_number_interview.dart

// PATTERN:
// 1. Math (Digit Extraction)
// 2. Power Calculation

// PROBLEM:
// Check if a number is an Armstrong number.
//
// Example:
// 153 → 1³ + 5³ + 3³ = 153 → true

void main() {
  List<int> tests = [153, 370, 371, 407, 123, 9474];

  for (int num in tests) {
    print("Number: $num");
    print("Brute Force  → ${isArmstrongBrute(num)}");
    print("Optimized    → ${isArmstrongOptimized(num)}");
    print("-------------------------------");
  }
}

// ============================================================
// 🎯 INTERVIEW FLOW
// ============================================================

// 1️⃣ Understanding:
// "Extract digits, raise to power, sum them."

// 2️⃣ Brute:
// "Store digits first, then process → extra space"

// 3️⃣ Optimal ⭐:
// "Process digits in single loop → O(d), O(1)"


// ============================================================
// 1️⃣ BRUTE FORCE (Extra Space)
// Time: O(d)
// Space: O(d)
// ============================================================

bool isArmstrongBrute(int num) {
  int original = num;

  List<int> digits = [];

  // Step 1: store digits
  while (num > 0) {
    digits.add(num % 10);
    num ~/= 10;
  }

  int expValue = digits.length;

  int sum = 0;

  // Step 2: compute power sum
  for (int baseValue in digits) {
    sum += power(baseValue, expValue);
  }

  return sum == original;
}


// ============================================================
// 2️⃣ OPTIMIZED ⭐
// Time: O(d)
// Space: O(1)
// ============================================================

bool isArmstrongOptimized(int num) {
  int original = num;

  int expValue = num.toString().length;

  int sum = 0;

  while (num > 0) {
    int baseValue = num % 10;
    sum += power(baseValue, expValue);
    num ~/= 10;
  }

  return sum == original;
}


// ============================================================
// POWER FUNCTION
// ============================================================

int power(int base, int exp) {
  int result = 1;

  for (int i = 0; i < exp; i++) {
    result *= base;
  }

  return result;
}