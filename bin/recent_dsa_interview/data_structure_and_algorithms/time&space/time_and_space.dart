// ==========================================================
// INPUT SIZE (n)
// ==========================================================
//
// n represents the size of the input.
//
// Example:
//
// Array = [10,20,30,40,50]
//
// n = 5
//
// If the array has:
//
// 10 elements      -> n = 10
// 1000 elements    -> n = 1000
// 100000 elements  -> n = 10^5
// 1000000000       -> n = 10^9
//
// ----------------------------------------------------------
// Rule of Thumb
// ----------------------------------------------------------
//
// Assume:
//
// 10^8 (100 million) simple operations
// can execute in about 1 second.
//
// This is NOT an official LeetCode rule.
// It is only a common approximation.
//

// ==========================================================
// Example : n = 10
// ==========================================================
//
// O(1)
// = 1 operation
//
// O(log n)
// = log₂(10)
// ≈ 3.32
// ≈ 4 operations (worst case)
//
// O(√n)
// = √10
// ≈ 3 operations
//
// O(n)
// = 10 operations
//
// O(n log n)
// = 10 × 4
// = 40 operations
//
// O(n²)
// = 10²
// = 100 operations
//
// O(n³)
// = 10³
// = 1000 operations
//
// O(2ⁿ)
// = 2¹⁰
// = 1024 operations
//
// O(n!)
// = 10!
// = 3,628,800 operations
//
// All of these are below 10^8,
// so they are generally acceptable
// for n = 10.
//

// ==========================================================
// Example : n = 1000
// ==========================================================
//
// O(n)
// = 1000
//
// O(log n)
// = log₂(1000)
// ≈ 10
//
// O(√n)
// ≈ 32
//
// O(n log n)
// = 1000 × 10
// = 10,000
//
// O(n²)
// = (1000)²
// = 1,000,000
// = 10^6
//
// O(n³)
// = (1000)³
// = 1,000,000,000
// = 10^9
//
// O(2ⁿ)
// = 2^1000
// Extremely large
//

// ==========================================================
// Example : n = 100000 (10^5)
// ==========================================================
//
// O(n)
// = 100000
//
// O(log n)
// = log₂(10^5)
// ≈ 17
//
// O(n log n)
// = 100000 × 17
// ≈ 1,700,000
//
// O(n²)
// = (10^5)²
// = 10^10
//
// O(n³)
// = (10^5)³
// = 10^15
//

// ==========================================================
// Example : n = 10^8
// ==========================================================
//
// O(n)
// = 10^8
//
// Usually acceptable.
//
// O(n log n)
//
// = 10^8 × 27
//
// ≈ 2.7 × 10^9
//
// Usually too slow.
//

// ==========================================================
// Example : n = 10^9
// ==========================================================
//
// O(log n)
// = log₂(10^9)
//
// ≈ 30 operations
//
// O(n)
// = 10^9 operations
//
// Usually too slow.
//

// ==========================================================
// O(1)
// ==========================================================
//
// Constant Time
//
// Does NOT depend on input.
//
// Example:
//
// for (int i = 0; i < 100; i++) {
//    print("Hello");
// }
//
// Always executes 100 times.
//
// Time Complexity
//
// O(100)
//
// Big-O ignores constants.
//
// Final Answer:
//
// O(1)

// ==========================================================
// O(n)
// ==========================================================
//
// Depends on input.
//
// for (int i = 0; i < n; i++) {
//    print("Hello");
// }
//
// n = 10
// -> 10 iterations
//
// n = 100
// -> 100 iterations
//
// n = 1000
// -> 1000 iterations
//
// Time Complexity
//
// O(n)

// ==========================================================
// O(n²)
// ==========================================================
//
// Two nested loops.
//
// for (...) {
//     for (...) {
//
//     }
// }
//
// Outer Loop
// = n
//
// Inner Loop
// = n
//
// Total
//
// n × n
//
// = n²
//
// Example
//
// n = 100
//
// Total iterations
//
// = 100 × 100
//
// = 10000
//

// ==========================================================
// Ignore Lower Order Terms
// ==========================================================
//
// Example
//
// O(n² + 2n + 1)
//
// Highest power
//
// n²
//
// Final Answer
//
// O(n²)
//
// Another Example
//
// O(n³ + n² + n + 100)
//
// Highest power
//
// n³
//
// Final Answer
//
// O(n³)

// ==========================================================
// O(log n)
// ==========================================================
//
// Logarithmic Time
//
// Every iteration reduces the problem size by half.
//
// Example:
//
// while (n > 1) {
//    n = n ~/ 2;
// }
//
// Example:
//
// n = 16
//
// 16
// ↓
// 8
// ↓
// 4
// ↓
// 2
// ↓
// 1
//
// Total iterations
//
// = 4
//
// Time Complexity
//
// O(log n)


// ==========================================================
// O(√n)
// ==========================================================
//
// Square Root Time
//
// Used when checking factors or divisors.
//
// Example:
//
// for (int i = 1; i * i <= n; i++) {
//
// }
//
// Example:
//
// n = 100
//
// √100
//
// = 10
//
// Total iterations
//
// = 10
//
// Time Complexity
//
// O(√n)


// ==========================================================
// O(n log n)
// ==========================================================
//
// Linearithmic Time
//
// One loop runs n times.
//
// Each iteration performs log n work.
//
// Total
//
// n × log n
//
// Example:
//
// n = 16
//
// log₂(16)
//
// = 4
//
// Total Operations
//
// = 16 × 4
//
// = 64
//
// Time Complexity
//
// O(n log n)


// ==========================================================
// O(n³)
// ==========================================================
//
// Three Nested Loops
//
// for (...) {
//    for (...) {
//       for (...) {
//
//       }
//    }
// }
//
// Outer Loop
// = n
//
// Middle Loop
// = n
//
// Inner Loop
// = n
//
// Total
//
// n × n × n
//
// = n³
//
// Example
//
// n = 10
//
// Total iterations
//
// = 10 × 10 × 10
//
// = 1000
//
// Time Complexity
//
// O(n³)


// ==========================================================
// O(2ⁿ)
// ==========================================================
//
// Exponential Time
//
// Every step creates two choices.
//
// Example:
//
// Include current element.
//
// OR
//
// Exclude current element.
//
// Total possibilities
//
// = 2ⁿ
//
// Example
//
// n = 3
//
// Total possibilities
//
// = 2³
//
// = 8
//
// n = 10
//
// Total possibilities
//
// = 2¹⁰
//
// = 1024
//
// Time Complexity
//
// O(2ⁿ)


// ==========================================================
// O(n!)
// ==========================================================
//
// Factorial Time
//
// Every element can appear in every position.
//
// Used while generating
// all permutations.
//
// Formula
//
// n!
//
// = n × (n-1) × (n-2) × ... × 1
//
// Example
//
// n = 5
//
// = 5 × 4 × 3 × 2 × 1
//
// = 120
//
// Example
//
// n = 10
//
// = 10!
//
// = 3,628,800
//
// Time Complexity
//
// O(n!)