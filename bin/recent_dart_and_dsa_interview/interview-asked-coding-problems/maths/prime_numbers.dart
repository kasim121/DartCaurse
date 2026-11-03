// ============================================================
// FILE: prime_number.dart
// TOPIC: Prime Number
// DIFFICULTY: Easy
// ============================================================

// DEFINITION:
//
// A prime number is a number greater than 1 that has exactly
// two factors: 1 and itself.
//
// Examples: 2, 3, 5, 7, 11, 13
//
// Non-prime examples: 0, 1, 4, 6, 8, 9
//
// ============================================================
// PROBLEM STATEMENT
// ============================================================
//
// Given an integer n, determine whether it is a prime number.
//
// INPUT:
// n = 7
//
// OUTPUT:
// true
//
// EXPLANATION:
//
// 7 is divisible only by 1 and 7.
// Therefore, 7 is a prime number.
//
// ============================================================
// APPROACH 1: BRUTE FORCE
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(1)
// ============================================================
//
// LOGIC:
// Check whether any number from 2 to n - 1 divides n.
// If a divisor exists, n is not prime.

bool isPrimeBruteForce(int n) {
  if (n < 2) return false;

  for (int i = 2; i < n; i++) {
    if (n % i == 0) {
      return false;
    }
  }

  return true;
}

// ============================================================
// APPROACH 2: OPTIMIZED
// TIME COMPLEXITY: O(sqrt(n))
// SPACE COMPLEXITY: O(1)
// ============================================================
//
// LOGIC:
//
// If n has a divisor greater than its square root,
// it must also have a corresponding divisor smaller
// than its square root.
//
// Therefore, we only need to check while i * i <= n.

bool isPrimeOptimized(int n) {
  if (n < 2) return false;

  for (int i = 2; i * i <= n; i++) {
    if (n % i == 0) {
      return false;
    }
  }

  return true;
}

// ============================================================
// MAIN FUNCTION
// ============================================================

void main() {
  int n = 7;

  print('Input: n = $n');

  print('Brute Force: ${isPrimeBruteForce(n)}');

  print('Optimized: ${isPrimeOptimized(n)}');
}

// ============================================================
// EXPECTED OUTPUT:
//
// Input: n = 7
// Brute Force: true
// Optimized: true
// ============================================================

// ============================================================
// ADDITIONAL TEST CASES
// ============================================================
//
// n = 1  -> false
// n = 2  -> true
// n = 4  -> false
// n = 9  -> false
// n = 13 -> true
//
// ============================================================
// INTERVIEW SUMMARY
// ============================================================
//
// Brute Force:
// Checks all possible divisors from 2 to n - 1.
//
// Optimized:
// Checks divisors only up to the square root of n.
//
// BEST APPROACH:
// Use the optimized approach because it reduces the time
// complexity from O(n) to O(sqrt(n)).
// ============================================================
