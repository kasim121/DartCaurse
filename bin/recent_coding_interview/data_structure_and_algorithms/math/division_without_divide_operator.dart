// FILE: complete_bitwise_and_division_guide.dart

// ======================================================
// 🧾 MASTER FILE: SHIFT OPERATORS + DIVISION PROBLEM
// ======================================================
//
// This file covers:
// 1. Comparison operators (<, >)
// 2. Bitwise shift operators (<<, >>)
// 3. Binary understanding
// 4. abs() concept
// 5. Divide Two Integers (Brute Force)
// 6. Divide Two Integers (Optimized using <<)
//
// ======================================================

void main() {

  // ======================================================
  // 1️⃣ COMPARISON OPERATORS
  // ======================================================
  int a = 5, b = 10;

  print(a < b); // true
  print(a > b); // false


  // ======================================================
  // 2️⃣ LEFT SHIFT (<<)
  // ======================================================
  int x = 5;

  print(x << 1); // 10
  print(x << 2); // 20


  // ======================================================
  // 3️⃣ RIGHT SHIFT (>>)
  // ======================================================
  int y = 10;

  print(y >> 1); // 5
  print(y >> 2); // 2


  // ======================================================
  // 4️⃣ abs() CONCEPT
  // ======================================================
  print((-10).abs()); // 10
  print((5).abs());   // 5


  // ======================================================
  // 🔴 NEW: BRUTE FORCE MANUAL TRACE (VERY IMPORTANT)
  // ======================================================
  //
  // We simulate:
  // 10 / 3
  //
  // Idea:
  // Keep subtracting divisor until it becomes smaller

  int dividend = 10;
  int divisor = 3;

  int temp = dividend;
  int count = 0;

  // 🔍 TRACE:
  //
  // temp = 10
  //
  // Iteration 1:
  // 10 - 3 = 7 → count = 1
  //
  // Iteration 2:
  // 7 - 3 = 4 → count = 2
  //
  // Iteration 3:
  // 4 - 3 = 1 → count = 3
  //
  // Iteration 4:
  // 1 < 3 → stop

  while (temp >= divisor) {
    temp -= divisor;
    count++;
  }

  print(count); // 3


  // ======================================================
  // 6️⃣ DIVISION - BRUTE FORCE (FUNCTION)
  // ======================================================
  print(divideBruteForce(10, 3)); // 3


  // ======================================================
  // 7️⃣ DIVISION - OPTIMIZED
  // ======================================================
  print(divideOptimized(10, 3)); // 3
}


// ======================================================
// 🔹 BRUTE FORCE DIVISION
// ======================================================
int divideBruteForce(int dividend, int divisor) {

  if (divisor == 0) {
    throw ArgumentError("Divisor cannot be zero");
  }

  bool isNegative = (dividend < 0) ^ (divisor < 0);

  int a = dividend.abs();
  int b = divisor.abs();

  int quotient = 0;

  while (a >= b) {
    a -= b;
    quotient++;
  }

  return isNegative ? -quotient : quotient;
}


// ======================================================
// 🔹 OPTIMIZED DIVISION USING <<
// ======================================================
int divideOptimized(int dividend, int divisor) {

  if (divisor == 0) {
    throw ArgumentError("Divisor cannot be zero");
  }

  bool isNegative = (dividend < 0) ^ (divisor < 0);

  int a = dividend.abs();
  int b = divisor.abs();

  int quotient = 0;

  while (a >= b) {

    int temp = b;
    int multiple = 1;

    while (a >= (temp << 1)) {
      temp <<= 1;
      multiple <<= 1;
    }

    a -= temp;
    quotient += multiple;
  }

  return isNegative ? -quotient : quotient;
}
