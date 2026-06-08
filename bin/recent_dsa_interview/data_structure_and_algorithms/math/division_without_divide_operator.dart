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

  // 👉 Just comparison, no binary involved


  // ======================================================
  // 2️⃣ LEFT SHIFT (<<)
  // ======================================================
  //
  // Rule:
  // x << n = x * (2^n)

  int x = 5;

  print(x << 1); // 10
  print(x << 2); // 20

  // 🔍 WHY?
  //
  // 5 = 00000101
  //
  // 5 << 1 → 00001010 = 10
  // 5 << 2 → 00010100 = 20
  //
  // Binary weights:
  // 128 64 32 16 8 4 2 1
  //
  // 00001010 → 8 + 2 = 10
  // 00010100 → 16 + 4 = 20


  // ======================================================
  // 3️⃣ RIGHT SHIFT (>>)
  // ======================================================
  //
  // Rule:
  // x >> n = x / (2^n)

  int y = 10;

  print(y >> 1); // 5
  print(y >> 2); // 2

  // 10 = 00001010
  // 10 >> 1 → 00000101 = 5
  // 10 >> 2 → 00000010 = 2


  // ======================================================
  // 4️⃣ MEMORY TRICKS
  // ======================================================
  //
  // << → LEFT → LOAD → INCREASE → MULTIPLY
  // >> → RIGHT → REMOVE → DECREASE → DIVIDE
  //
  // Short:
  // << = double
  // >> = half


  // ======================================================
  // 5️⃣ abs() CONCEPT
  // ======================================================
  //
  // abs(x):
  // if x >= 0 → x
  // if x < 0  → -x
  //
  // Example:
  print((-10).abs()); // 10
  print((5).abs());   // 5


  // ======================================================
  // 6️⃣ DIVISION - BRUTE FORCE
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

  bool isNegative = (dividend < 0) ^ (divisor < 0);// false ^ false = false
                                                   // true ^ true = false
                                                   // false ^ true = true
                                                   // true ^ false = true

  int a = dividend.abs();// absolute value of dividend
  // We use absolute values to handle negative numbers uniformly.
  int b = divisor.abs();// absolute value of divisor
  // We use absolute values to handle negative numbers uniformly.

  int quotient = 0;

  // TRACE:
  // 10 - 3 = 7 → q=1
  // 7 - 3 = 4 → q=2
  // 4 - 3 = 1 → q=3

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

  int a = dividend.abs(); // 10
  int b = divisor.abs();  // 3

  int quotient = 0;

  // ===============================================
  // 🔍 TRACE (10 / 3)
  // ===============================================
  //
  // Step 1:
  // temp = 3
  // temp << 1 = 6 (valid)
  // temp << 2 = 12 (too big)
  //
  // Use 6:
  // a = 10 - 6 = 4
  // quotient = 2
  //
  // Step 2:
  // temp = 3
  // temp << 1 = 6 (too big)
  //
  // Use 3:
  // a = 4 - 3 = 1
  // quotient = 3
  //
  // Done

  while (a >= b) {

    int temp = b;
    int multiple = 1;

    // doubling using <<
    while (a >= (temp << 1)) {
      temp <<= 1;        // multiply by 2
      multiple <<= 1;    // multiply by 2
    }

    a -= temp;
    quotient += multiple;
  }

  return isNegative ? -quotient : quotient;
}


