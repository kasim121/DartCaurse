
// ============================================================
// FILE: fibonacci_series.dart
// TOPIC: Fibonacci Series
// DIFFICULTY: Easy
// ============================================================
//
// DEFINITION:
// Each Fibonacci number is the sum of the previous two numbers.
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
// 1. Print the first n Fibonacci numbers.
// 2. Find the Fibonacci number at index n.
//
// INPUT:
// n = 7
//
// SERIES OUTPUT:
// [0, 1, 1, 2, 3, 5, 8]
//
// NTH NUMBER OUTPUT:
// F(7) = 13
//
// Note: Fibonacci indexing starts at F(0) = 0.
//
// ============================================================
// APPROACH 1: ITERATIVE FIBONACCI SERIES
// TIME: O(n)
// SPACE: O(n) including output list
// ============================================================

List<int> fibonacciSeries(int n) {
  List<int> result = [];

  if (n <= 0) return result;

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
// APPROACH 2: ITERATIVE NTH FIBONACCI NUMBER
// TIME: O(n)
// SPACE: O(1)
// ============================================================
//
// Returns the Fibonacci number at index n.
//
// Example:
// fibIterative(0) = 0
// fibIterative(1) = 1
// fibIterative(6) = 8
// fibIterative(7) = 13
//
// ============================================================

int fibIterative(int n) {
  if (n < 0) {
    throw ArgumentError('n must be non-negative');
  }

  int first = 0;
  int second = 1;

  for (int i = 0; i < n; i++) {
    int next = first + second;
    first = second;
    second = next;
  }

  return first;
}

// ============================================================
// APPROACH 3: RECURSION
// TIME: O(2^n) approximately
// SPACE: O(n) due to recursive call stack
// ============================================================

int fibonacciRecursive(int n) {
  if (n < 0) {
    throw ArgumentError('n must be non-negative');
  }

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
  int n = 7;

  // Example 1: First n Fibonacci numbers
  print('--- Fibonacci Series ---');
  print('Input: n = $n');
  print('Output: ${fibonacciSeries(n)}');

  // Example 2: Iterative nth Fibonacci number
  print('\n--- Iterative Approach ---');
  print('F(0) = ${fibIterative(0)}');
  print('F(1) = ${fibIterative(1)}');
  print('F(6) = ${fibIterative(6)}');
  print('F(7) = ${fibIterative(7)}');

  // Example 3: Recursive nth Fibonacci number
  print('\n--- Recursive Approach ---');
  print('F(6) = ${fibonacciRecursive(6)}');
  print('F(7) = ${fibonacciRecursive(7)}');

  // Example 4: Edge cases
  print('\n--- Edge Cases ---');
  print('n = 0: ${fibonacciSeries(0)}');
  print('n = 1: ${fibonacciSeries(1)}');
  print('F(0): ${fibIterative(0)}');
  print('F(1): ${fibIterative(1)}');
}

// ============================================================
// EXPECTED OUTPUT
// ============================================================
//
// --- Fibonacci Series ---
// Input: n = 7
// Output: [0, 1, 1, 2, 3, 5, 8]
//
// --- Iterative Approach ---
// F(0) = 0
// F(1) = 1
// F(6) = 8
// F(7) = 13
//
// --- Recursive Approach ---
// F(6) = 8
// F(7) = 13
//
// --- Edge Cases ---
// n = 0: []
// n = 1: [0]
// F(0): 0
// F(1): 1
//
// ============================================================
// IMPORTANT INTERVIEW POINTS
// ============================================================
//
// 1. F(0) = 0 and F(1) = 1.
// 2. fibonacciSeries(n) returns the first n numbers.
// 3. fibIterative(n) returns the number at index n.
// 4. Iteration takes O(n) time and O(1) auxiliary space
//    when calculating a single Fibonacci number.
// 5. Basic recursion takes exponential time.
// 6. Iteration is generally preferable for efficiency.
// 7. Be careful: the first n numbers and the number at
//    index n are two different problems.
//
// ============================================================
