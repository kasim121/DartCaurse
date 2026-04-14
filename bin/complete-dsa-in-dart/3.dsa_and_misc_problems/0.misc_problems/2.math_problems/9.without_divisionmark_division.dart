// File: division_without_operator_interview.dart

// PATTERN:
// 1. Simulation (Repeated Subtraction)
// 2. Math + Bit Manipulation (Doubling using Shift) ⭐

// PROBLEM:
// Perform integer division without using /, %, ~/
//
// Example:
// 20 / 4 → 5
// 15 / 2 → 7

// File: division_without_operator_interview.dart

/*
============================================================
🧠 LOGIC OPERATORS (TRUTH TABLES YOU MUST KNOW)
============================================================

1️⃣ XOR (^) → TRUE when values are DIFFERENT

A      B      A ^ B
-------------------
false  false  false
true   true   false
true   false  true
false  true   true

👉 Used here to detect SIGN difference


2️⃣ AND (&&)

A      B      A && B
--------------------
true   true   true
else → false

👉 Both must be true


3️⃣ OR (||)

A      B      A || B
--------------------
false  false  false
else → true

👉 At least one true


4️⃣ NOT (!)

A      !A
---------
true   false
false  true

============================================================
🧠 BIT SHIFT OPERATORS
============================================================

1️⃣ LEFT SHIFT (<<)

value << 1  → multiply by 2
value << 2  → multiply by 4

Example:
4 << 1 = 8
4 << 2 = 16

Binary:
4  = 00000100
<<1 → 00001000 = 8
<<1 → 00010000 = 16

👉 Used in optimized division for doubling


2️⃣ RIGHT SHIFT (>>)

value >> 1 → divide by 2

Example:
16 >> 1 = 8
8 >> 1  = 4

Binary:
16 = 00010000
>>1 → 00001000 = 8

👉 Not used here, but important concept

============================================================
*/

void main() {
  List<List<int>> tests = [
    [20, 4],
    [15, 2],
    [-20, 4],
    [20, -4],
    [-20, -4],
  ];

  /*
  ============================================================
  🔍 EXPECTED OUTPUT TRACE
  ============================================================

  Case 1: 20 / 4
  Same sign → positive
  Result = 5

  Case 2: 15 / 2
  Same sign → positive
  15 / 2 = 7 (integer division)
  Result = 7

  Case 3: -20 / 4
  Different sign → negative
  Result = -5

  Case 4: 20 / -4
  Different sign → negative
  Result = -5

  Case 5: -20 / -4
  Same sign → positive
  Result = 5
  */

  for (var t in tests) {
    int a = t[0], b = t[1];

    print("Input: $a / $b");
    print("Brute Force → ${divideBruteForce(a, b)}");
    print("Optimized   → ${divideOptimized(a, b)}");
    print("-------------------------------");
  }
}

// ============================================================
// 1️⃣ BRUTE FORCE (WITH TRACE)
// ============================================================

int divideBruteForce(int dividend, int divisor) {
  if (divisor == 0) {
    throw Exception("Division by zero");
  }

  /*
  ============================
  🔍 SIGN TRACE (XOR)
  ============================

  Example: -20 / 4

  dividend < 0 → true
  divisor < 0  → false

  true ^ false = true

  👉 Result will be NEGATIVE


  Example: -20 / -4

  true ^ true = false

  👉 Result will be POSITIVE
  */

  bool isNegative = (dividend < 0) ^ (divisor < 0);

  int a = dividend.abs();
  int b = divisor.abs();

  int quotient = 0;

  /*
  Example: 20 / 4

  a = 20

  20 → 16 → 12 → 8 → 4 → 0
  quotient = 5
  */

  while (a >= b) {
    a -= b;
    quotient++;
  }

  /*
  FINAL OUTPUT LOGIC:

  if isNegative = true → return -quotient
  else → return quotient
  */

  return isNegative ? -quotient : quotient;
}

// ============================================================
// 2️⃣ OPTIMIZED (BIT MANIPULATION)
// ============================================================

int divideOptimized(int dividend, int divisor) {
  if (divisor == 0) {
    throw Exception("Division by zero");
  }

  /*
  ============================
  🔍 SIGN TRACE (XOR)
  ============================

  Example: 20 / -4

  false ^ true = true

  👉 NEGATIVE RESULT
  */

  bool isNegative = (dividend < 0) ^ (divisor < 0);

  int a = dividend.abs(); // e.g. 20
  int b = divisor.abs();  // e.g. 4

  int quotient = 0;

  /*
  ============================
  🔍 CORE TRACE (20 / 4)
  ============================

  Instead of:
  20 - 4 - 4 - 4 - 4 - 4

  We use LEFT SHIFT (<<)

  Step 1:
  value = 4
  multiple = 1

  Doubling:

  value = 4 << 1 = 8
  multiple = 2

  value = 8 << 1 = 16
  multiple = 4

  value = 16 << 1 = 32 (STOP, too big)

  👉 Largest chunk = 16

  Subtract:
  a = 20 - 16 = 4
  quotient = 4

  Step 2:
  a = 4

  value = 4 (no doubling possible)

  a = 4 - 4 = 0
  quotient = 5

  FINAL ANSWER = 5
  */

  while (a >= b) {
    int value = b;
    int multiple = 1;

    /*
    LEFT SHIFT WORKING:

    value <<= 1 means:
    value = value * 2

    multiple <<= 1 means:
    multiple = multiple * 2
    */

    while ((value << 1) <= a) {
      value <<= 1;
      multiple <<= 1;
    }

    a -= value;
    quotient += multiple;
  }

  /*
  FINAL OUTPUT:

  Apply sign:
  negative → -quotient
  positive → quotient
  */

  return isNegative ? -quotient : quotient;
}
