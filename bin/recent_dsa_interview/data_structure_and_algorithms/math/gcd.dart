// File: gcd_interview.dart

// ======================================================
// GREATEST COMMON DIVISOR (GCD)
// ======================================================
//
// Approaches:
// 1. Brute Force
// 2. Euclidean Algorithm ⭐
//
// Time Complexity:
// Brute  : O(min(a, b))
// Optimal: O(log(min(a, b)))

void main() {
  int a = 48;
  int b = 18;

  print("Brute   → ${gcdBrute(a, b)}");
  print("Optimal → ${gcdOptimal(a, b)}");
}

// ======================================================
// 1. BRUTE FORCE
// Time: O(min(a, b))
// Space: O(1)
// ======================================================

int gcdBrute(int a, int b) {
  int gcd = 1;

  for (int i = 1; i <= (a < b ? a : b); i++) {
    if (a % i == 0 && b % i == 0) {
      gcd = i;
    }
  }

  return gcd;
}

// ======================================================
// 2. EUCLIDEAN ALGORITHM ⭐
// Time: O(log(min(a, b)))
// Space: O(1)
// ======================================================

int gcdOptimal(int a, int b) {
  while (b != 0) {
    int remainder = a % b;
    a = b;
    b = remainder;
  }

  return a;
}

