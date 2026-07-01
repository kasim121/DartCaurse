// File: swap_numbers_interview.dart

// ============================================================
// SWAP TWO NUMBERS
// ============================================================

// Approaches:
// 1. Using Temp Variable ⭐ (Most Recommended)
// 2. Using Arithmetic Operators
// 3. Using XOR Operator ⭐

// Time Complexity: O(1)
// Space Complexity: O(1)

void main() {
  int a = 10;
  int b = 20;

  print("Original      → a = $a, b = $b");
  print("Temp Variable → ${swapWithTemp(a, b)}");
  print("Arithmetic    → ${swapArithmetic(a, b)}");
  print("XOR Swap      → ${swapXOR(a, b)}");
}

// ============================================================
// 1. USING TEMP VARIABLE ⭐
// ============================================================

List<int> swapWithTemp(int a, int b) {
  int temp = a;
  a = b;
  b = temp;
  return [a, b];
}

// ============================================================
// 2. USING ARITHMETIC
// ============================================================

List<int> swapArithmetic(int a, int b) {
  a = a + b;
  b = a - b;
  a = a - b;
  return [a, b];
}

// ============================================================
// 3. USING XOR
// ============================================================

List<int> swapXOR(int a, int b) {
  a = a ^ b;
  b = a ^ b;
  a = a ^ b;
  return [a, b];
}
