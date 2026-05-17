// File: swap_numbers_interview.dart

// PROBLEM:
// Swap two numbers.
//
// Example:
// a = 10, b = 20
// After swap:
// a = 20, b = 10

void main() {

  int a = 10;
  int b = 20;

  print("Original → a = $a, b = $b");

  print("Temp Variable → ${swapWithTemp(a, b)}");

  print("Arithmetic    → ${swapArithmetic(a, b)}");

  print("XOR Swap      → ${swapXOR(a, b)}");
}

// ============================================================
// 1️⃣ USING TEMP VARIABLE ⭐
// Time: O(1)
// Space: O(1)
// ============================================================

List<int> swapWithTemp(int a, int b) {

  int temp = a;

  a = b;

  b = temp;

  return [a, b];
}

// ============================================================
// 2️⃣ ARITHMETIC METHOD
// Time: O(1)
// Space: O(1)
// ============================================================

List<int> swapArithmetic(int a, int b) {

  a = a + b;

  b = a - b;

  a = a - b;

  return [a, b];
}

// ============================================================
// 3️⃣ XOR METHOD ⭐
// Time: O(1)
// Space: O(1)
// ============================================================

List<int> swapXOR(int a, int b) {

  a = a ^ b;

  b = a ^ b;

  a = a ^ b;

  return [a, b];
}