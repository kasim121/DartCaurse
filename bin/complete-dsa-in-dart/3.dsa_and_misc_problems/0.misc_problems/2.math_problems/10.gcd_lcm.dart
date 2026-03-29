// File: gcd_lcm_interview.dart

// PATTERN:
// 1. Brute Force → check all divisors
// 2. Better → iterate till min(a, b)
// 3. Optimal → Euclidean Algorithm ⭐

// PROBLEM:
// Find GCD and LCM of two numbers.
//
// Example:
// a = 12, b = 18 → GCD = 6, LCM = 36

void main() {
  int a = 12;
  int b = 18;

  print("Input: a = $a, b = $b");

  print("Brute GCD   → ${gcdBrute(a, b)}");
  print("Better GCD  → ${gcdBetter(a, b)}");
  print("Optimal GCD → ${gcdOptimal(a, b)}");

  print("LCM         → ${lcm(a, b)}");
}


// ============================================================
// 1️⃣ BRUTE FORCE
// Check all numbers from 1 to min(a, b)
// Time: O(min(a,b))
// ============================================================

int gcdBrute(int a, int b) {
  int gcd = 1;

  for (int i = 1; i <= a && i <= b; i++) {
    if (a % i == 0 && b % i == 0) {
      gcd = i;
    }
  }

  return gcd;
}


// ============================================================
// 2️⃣ BETTER
// Loop backward from min(a, b)
// Time: O(min(a,b))
// ============================================================

int gcdBetter(int a, int b) {
  int minVal = a < b ? a : b;

  for (int i = minVal; i >= 1; i--) {
    if (a % i == 0 && b % i == 0) {
      return i;
    }
  }

  return 1;
}


// ============================================================
// 3️⃣ OPTIMAL ⭐ EUCLIDEAN ALGORITHM
// Time: O(log n)
// ============================================================

int gcdOptimal(int a, int b) {
  while (b != 0) {
    int temp = b;
    b = a % b;
    a = temp;
  }

  return a;
}


// ============================================================
// LCM USING GCD
// Formula: LCM = (a * b) / GCD
// ============================================================

int lcm(int a, int b) {
  return (a * b) ~/ gcdOptimal(a, b);
}