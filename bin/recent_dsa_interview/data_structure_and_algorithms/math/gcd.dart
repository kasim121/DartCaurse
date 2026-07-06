// File: gcd_interview.dart

// ======================================================
// GREATEST COMMON DIVISOR (GCD)
// ======================================================
//
// Approaches:
// 1. Euclidean Algorithm ⭐
//
// Time Complexity:
// Brute  : O(min(a, b))
// Optimal: O(log(min(a, b)))

void main() {
  int a = 48;
  int b = 18;

  print("Optimal → ${gcdOptimal(a, b)}");
}



// ======================================================
// 1. EUCLIDEAN ALGORITHM ⭐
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

