// File: fibonacci_interview_clean.dart
// Note : Exponential growth + repeated work = failure

// PATTERN:
// 1. Brute Force → Recursion
// 2. Better → DP (Tabulation - Iterative)
// 3. Optimal → DP (Space Optimized - Iterative) ⭐

// PROBLEM:
// Find nth Fibonacci number.
//
// Example:
// F(5) = 5 → 0,1,1,2,3,5
/*

Prime	n <= 1 → false, n == 2 → true
Factorial	n < 0 → invalid, n == 0/1 → 1
Fibonacci	n < 0 → invalid, n == 0 → 0, n == 1 → 1

*/
void main() {
  int n = 7;

  print("n = $n");
  print("Brute Force (Recursion) → ${fibBrute(n)}");
  print("Better (DP Array)       → ${fibBetter(n)}");
  print("Optimal (Iterative DP)  → ${fibOptimal(n)}");
}

// ============================================================
// 🎯 INTERVIEW FLOW
// ============================================================

// 1️⃣ Brute:
// "Recursive → exponential time"

// 2️⃣ Better:
// "Use DP array (tabulation) → O(n)"

// 3️⃣ Optimal ⭐:
// "Use 2 variables → iterative DP → O(1) space"


// ============================================================
// 1️⃣ BRUTE FORCE (RECURSION)
// Time: O(2^n)
// Space: O(n)
// ============================================================

int fibBrute(int n) {
  if (n <= 1) return n;

  return fibBrute(n - 1) + fibBrute(n - 2);
}


// ============================================================
// 2️⃣ BETTER (DP - TABULATION)
// Time: O(n)
// Space: O(n)
// ============================================================

int fibBetter(int n) {
  if (n <= 1) return n;

  List<int> dp = List.filled(n + 1, 0);

  dp[0] = 0;
  dp[1] = 1;

  for (int i = 2; i <= n; i++) {
    dp[i] = dp[i - 1] + dp[i - 2];
  }

  return dp[n];
}


// ============================================================
// 3️⃣ OPTIMAL ⭐ (ITERATIVE DP)
// Time: O(n)
// Space: O(1)
// ============================================================

int fibOptimal(int n) {
  if (n <= 1) return n;

  int a = 0; // F(0)
  int b = 1; // F(1)

  for (int i = 2; i <= n; i++) {
    int next = a + b;

    a = b;
    b = next;
  }

  return b;
}
