```dart
// ============================================================
// FILE: swap_two_numbers_without_temp.dart
// TOPIC: Variables, Arithmetic Operators, XOR
// PROBLEM: Swap Two Numbers Without a Temporary Variable
// ============================================================
//
// PROBLEM STATEMENT:
// Swap the values of two variables without using a third
// temporary variable.
//
// Example:
// Before swapping:
// a = 10
// b = 20
//
// After swapping:
// a = 20
// b = 10
//
// We will explore three approaches:
// 1. Addition and subtraction
// 2. Multiplication and division
// 3. XOR bitwise operator
//
// RECOMMENDED:
// Use the XOR approach to understand bitwise swapping.
// In real-world code, a temporary variable or a record/record
// destructuring approach is usually clearer.
//
// ============================================================
// APPROACH 1: ADDITION AND SUBTRACTION
// ============================================================
//
// LOGIC:
//
// Step 1: a = a + b
// Step 2: b = a - b
// Step 3: a = a - b
//
// EXAMPLE:
//
// Initial:
// a = 10
// b = 20
//
// Step 1:
// a = a + b
// a = 10 + 20 = 30
//
// State:
// a = 30
// b = 20
//
// Step 2:
// b = a - b
// b = 30 - 20 = 10
//
// State:
// a = 30
// b = 10
//
// Step 3:
// a = a - b
// a = 30 - 10 = 20
//
// Final:
// a = 20
// b = 10
//
// TIME COMPLEXITY: O(1)
// SPACE COMPLEXITY: O(1)
//
// CAUTION:
// This method can overflow in fixed-width integer types.
// Dart VM integers have different behavior depending on the
// platform, so this is not the best general-purpose approach.

void swapUsingAddition() {
  int a = 10;
  int b = 20;

  print("Addition — Before: a = $a, b = $b");

  a = a + b;
  b = a - b;
  a = a - b;

  print("Addition — After:  a = $a, b = $b");
}

// ============================================================
// APPROACH 2: MULTIPLICATION AND DIVISION
// ============================================================
//
// LOGIC:
//
// Step 1: a = a * b
// Step 2: b = a ~/ b
// Step 3: a = a ~/ b
//
// EXAMPLE:
//
// Initial:
// a = 10
// b = 20
//
// Step 1:
// a = 10 * 20 = 200
//
// Step 2:
// b = 200 ~/ 20 = 10
//
// Step 3:
// a = 200 ~/ 10 = 20
//
// Final:
// a = 20
// b = 10
//
// TIME COMPLEXITY: O(1)
// SPACE COMPLEXITY: O(1)
//
// CAUTION:
// This method fails if either value is zero and can overflow.
// It is also unsuitable for general numbers because division
// can lose information. Use only to understand the technique.

void swapUsingMultiplication() {
  int a = 10;
  int b = 20;

  print("Multiplication — Before: a = $a, b = $b");

  if (a != 0 && b != 0) {
    a = a * b;
    b = a ~/ b;
    a = a ~/ b;
  }

  print("Multiplication — After:  a = $a, b = $b");
}

// ============================================================
// APPROACH 3: XOR BITWISE OPERATOR
// ============================================================
//
// XOR SYMBOL: ^
//
// XOR rules:
// 0 ^ 0 = 0
// 0 ^ 1 = 1
// 1 ^ 0 = 1
// 1 ^ 1 = 0
//
// IMPORTANT PROPERTY:
// a ^ a = 0
// a ^ 0 = a
//
// LOGIC:
//
// Step 1: a = a ^ b
// Step 2: b = a ^ b
// Step 3: a = a ^ b
//
// EXAMPLE:
// a = 10  (binary 1010)
// b = 20  (binary 10100)
//
// Conceptually, XOR combines the bit patterns so the original
// values can be recovered in the next two steps.
//
// Final:
// a = 20
// b = 10
//
// TIME COMPLEXITY: O(1)
// SPACE COMPLEXITY: O(1)
//
// CAUTION:
// Do not use this method when both variables refer to the same
// storage location. In ordinary Dart local variables, use the
// method only when swapping two distinct variables.

void swapUsingXor() {
  int a = 10;
  int b = 20;

  print("XOR — Before: a = $a, b = $b");

  a = a ^ b;
  b = a ^ b;
  a = a ^ b;

  print("XOR — After:  a = $a, b = $b");
}

// ============================================================
// RECOMMENDED REAL-WORLD APPROACH
// ============================================================
//
// In production code, clarity is usually more important than
// avoiding one temporary variable.
//
// Dart also supports records and destructuring in modern
// versions of the language. A simple temporary variable works
// across Dart versions:
//
// int temp = a;
// a = b;
// b = temp;
//
// This is easier to read and avoids arithmetic overflow risks.
//
// ============================================================
// MAIN FUNCTION
// ============================================================

void main() {
  swapUsingAddition();

  print("");

  swapUsingMultiplication();

  print("");

  swapUsingXor();
}

// ============================================================
// KEY POINTS TO REMEMBER
// ============================================================
//
// 1. Addition/subtraction:
//    a = a + b
//    b = a - b
//    a = a - b
//
// 2. Multiplication/division:
//    Can fail with zero and overflow; avoid in production.
//
// 3. XOR:
//    a = a ^ b
//    b = a ^ b
//    a = a ^ b
//
// 4. All three use O(1) time and O(1) extra space.
//
// 5. Best practice:
//    Prefer a temporary variable for readable, reliable code.
//
// ============================================================
```
