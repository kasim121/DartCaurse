// File: fibonacci_interview.dart

// ======================================================
//                FIBONACCI NUMBER
// ======================================================
//
// Problem:
// Find the nth Fibonacci number.
//
// Example:
// Input : n = 7
// Output: 13
//
// Fibonacci Series:
// 0, 1, 1, 2, 3, 5, 8, 13...
//
// ======================================================
// APPROACHES
// ======================================================
//
// 1. Brute Force (Recursion)
//    Time  : O(2^n)
//    Space : O(n)
//
// 2. Optimal (Space Optimized DP)
//    Time  : O(n)
//    Space : O(1)
//
// ======================================================

void main() {
  int n = 7;

  print("n = $n");
  print("Brute Force : ${fibBrute(n)}");
  print("Optimal     : ${fibOptimal(n)}");
}

// ======================================================
// WHY BRUTE FORCE FAILS ?
// ======================================================
//
// Fibonacci follows:
//
//            F(n) = F(n-1) + F(n-2)
//
// Every recursive call generates TWO more recursive calls.
//
// Example : fib(5)
//
//                     fib(5)
//                   /        \
//              fib(4)       fib(3)
//             /     \       /     \
//        fib(3)   fib(2) fib(2)  fib(1)
//        /   \      / \     / \
//   fib(2) fib(1) 1   0   1   0
//    / \
//   1   0
//
// Notice:
//
// ❌ fib(3) is calculated 2 times
// ❌ fib(2) is calculated 3 times
// ❌ fib(1) is calculated 5 times
// ❌ fib(0) is calculated 3 times
//
// The same work keeps repeating.
//
// ------------------------------------------------------
// As n increases, recursive calls grow exponentially.
//
// Approximate number of recursive calls:
//
// n = 5   → 15 calls
// n = 10  → 177 calls
// n = 20  → 21,891 calls
// n = 30  → 2,692,537 calls
// n = 40  → 331,160,281 calls
// n = 45  → 3,672,623,805 calls
// n = 50  → 40+ Billion calls 🤯
//
// Growth Visualization
//
// n=5
// █
//
// n=10
// ███
//
// n=20
// ███████████████
//
// n=30
// ███████████████████████████████████████
//
// n=40
// █████████████████████████████████████████████████████████████
//
// As input increases slightly,
// the number of recursive calls explodes.
//
// Therefore:
//
// Time Complexity = O(2^n)
//
// ======================================================
// HOW OPTIMAL APPROACH SOLVES THIS ?
// ======================================================
//
// Observation:
//
// Every Fibonacci number depends ONLY on:
//
//      F(n-1)
//      F(n-2)
//
// So instead of recomputing them,
// keep only the previous two answers.
//
// Example (n = 5)
//
// Initial:
//
// prev2 = 0
// prev1 = 1
//
// i = 2
// current = 0 + 1 = 1
//
// prev2 = 1
// prev1 = 1
//
// --------------------
//
// i = 3
// current = 1 + 1 = 2
//
// prev2 = 1
// prev1 = 2
//
// --------------------
//
// i = 4
// current = 1 + 2 = 3
//
// prev2 = 2
// prev1 = 3
//
// --------------------
//
// i = 5
// current = 2 + 3 = 5
//
// prev2 = 3
// prev1 = 5
//
// Final Answer = 5
//
// ------------------------------------------------------
// Total computations:
//
// n = 5  → 4 iterations
// n = 10 → 9 iterations
// n = 20 → 19 iterations
// n = 30 → 29 iterations
// n = 40 → 39 iterations
// n = 50 → 49 iterations
//
// Every Fibonacci number is computed exactly ONCE.
//
// ✔ No repeated calculations
// ✔ No recursion
// ✔ No DP array
// ✔ Only two variables
//
// Therefore:
//
// Time Complexity = O(n)
// Space Complexity = O(1)
//
// ======================================================
// 1. BRUTE FORCE (RECURSION)
// ======================================================
//
// Time  : O(2^n)
// Space : O(n)
//

int fibBrute(int n) {
  if (n <= 1) return n;

  return fibBrute(n - 1) + fibBrute(n - 2);
}

// ======================================================
// 2. OPTIMAL (SPACE OPTIMIZED DP)
// ======================================================
//
// Time  : O(n)
// Space : O(1)
//

int fibOptimal(int n) {
  if (n <= 1) return n;

  int prev2 = 0;
  int prev1 = 1;

  for (int i = 2; i <= n; i++) {
    int current = prev1 + prev2;

    prev2 = prev1;
    prev1 = current;
  }

  return prev1;
}