// ============================================================
// FILE: fibonacci_series.dart
// TOPIC: Fibonacci Series
// DIFFICULTY: Easy
// ============================================================

// DEFINITION:
//
// The Fibonacci series is a sequence in which each number
// is the sum of the previous two numbers.
//
// Starting values: 0 and 1
//
// SERIES:
// 0, 1, 1, 2, 3, 5, 8, 13, 21, 34, ...
//
// FORMULA:
// F(n) = F(n - 1) + F(n - 2)
//
// ============================================================
// PROBLEM STATEMENT
// ============================================================
//
// Given an integer n, print the first n numbers of the
// Fibonacci series.
//
// INPUT:
// n = 7
//
// OUTPUT:
// [0, 1, 1, 2, 3, 5, 8]
//
// EXPLANATION:
// 0 + 1 = 1
// 1 + 1 = 2
// 1 + 2 = 3
// 2 + 3 = 5
// 3 + 5 = 8
//
// ============================================================
// APPROACH 1: ITERATIVE
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(1) excluding output storage
// ============================================================

List<int> fibonacciSeries(int n) {
  List<int> result = [];

  int first = 0;
  int second = 1;

  for (int i = 0; i < n; i++) {
    result.add(first);

    int next = first + second;
    first = second;
    second = next;
  }

  return result;
}

// ============================================================
// APPROACH 2: RECURSION
// TIME COMPLEXITY: O(2^n) for calculating F(n)
// ============================================================

int fibonacciRecursive(int n) {
  if (n <= 1) {
    return n;
  }

  return fibonacciRecursive(n - 1) +
      fibonacciRecursive(n - 2);
}

// ============================================================
// MAIN FUNCTION
// ============================================================

void main() {
  // Example 1
  int n = 7;

  print('Input: n = $n');
  print('Output: ${fibonacciSeries(n)}');

  // Example 2
  print('Fibonacci number at index 6: '
      '${fibonacciRecursive(6)}');

  // Example 3: Edge cases
  print('n = 0: ${fibonacciSeries(0)}');
  print('n = 1: ${fibonacciSeries(1)}');
}

// ============================================================
// EXPECTED OUTPUT:
//
// Input: n = 7
// Output: [0, 1, 1, 2, 3, 5, 8]
// Fibonacci number at index 6: 8
// n = 0: []
// n = 1: [0]
//
// ============================================================
// IMPORTANT INTERVIEW POINTS
// ============================================================
//
// 1. Iteration is more efficient than basic recursion.
// 2. The first Fibonacci number is F(0) = 0.
// 3. The second Fibonacci number is F(1) = 1.
// 4. Each subsequent number is the sum of the previous two.
// 5. fibonacciSeries(n) returns the first n numbers.
// 6. fibonacciRecursive(n) returns the number at index n.
//
// ============================================================
