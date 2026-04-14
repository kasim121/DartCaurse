// File: swap_numbers_interview.dart

// PATTERN:
// 1. Using Temp Variable (Safe & Recommended) ⭐
// 2. Arithmetic (No temp)
// 3. Bit Manipulation (XOR) ⭐

// PROBLEM:
// Swap two numbers without using extra space.

void main() {
  int a = 10;
  int b = 20;

  print("Original: a = $a, b = $b");

  // Method 1
  var res1 = swapWithTemp(a, b);
  print("Temp       → a = ${res1[0]}, b = ${res1[1]}");

  // Method 2
  var res2 = swapArithmetic(a, b);
  print("Arithmetic → a = ${res2[0]}, b = ${res2[1]}");

  // Method 3
  var res3 = swapXOR(a, b);
  print("XOR        → a = ${res3[0]}, b = ${res3[1]}");
}

// ============================================================
// 1️⃣ USING TEMP VARIABLE ⭐ (BEST)
// Time: O(1)
// ============================================================

List<int> swapWithTemp(int a, int b) {
  int temp = a;
  a = b;
  b = temp;

  return [a, b];
}


// ============================================================
// 2️⃣ ARITHMETIC (NO TEMP)
// Time: O(1)
// ============================================================

List<int> swapArithmetic(int a, int b) {
  a = a + b;
  b = a - b;
  a = a - b;

  return [a, b];
}


// ============================================================
// 3️⃣ XOR SWAP ⭐
// Pattern: Bit Manipulation
// Time: O(1)
// ============================================================

List<int> swapXOR(int a, int b) {
  a = a ^ b;
  b = a ^ b;
  a = a ^ b;

  return [a, b];
}