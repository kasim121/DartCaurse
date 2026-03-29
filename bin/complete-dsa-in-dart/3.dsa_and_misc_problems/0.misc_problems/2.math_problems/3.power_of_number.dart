// File: power_interview.dart

// PATTERN:
// 1. Brute Force → Loop multiplication
// 2. Better → Recursion
// 3. Optimal → Binary Exponentiation ⭐

// PROBLEM:
// Compute base^power
//
// Example:
// 2^3 = 8

void main() {
  int base = 2;
  int power = 4;

  print("Base: $base, Power: $power");

  print("Brute   → ${powerBrute(base, power)}");
  print("Better  → ${powerRecursive(base, power)}");
  print("Optimal → ${powerOptimal(base, power)}");
}

// ============================================================
// 1️⃣ BRUTE FORCE
// Time: O(n)
// ============================================================

int powerBrute(int base, int power) {
  int result = 1;

  for (int i = 0; i < power; i++) {
    result *= base;
  }

  return result;
}


// ============================================================
// 2️⃣ BETTER (RECURSION)
// Time: O(n)
// ============================================================

int powerRecursive(int base, int power) {
  if (power == 0) return 1;

  return base * powerRecursive(base, power - 1);
}


// ============================================================
// 3️⃣ OPTIMAL ⭐ (BINARY EXPONENTIATION)
// Time: O(log n)
// ============================================================

int powerOptimal(int base, int power) {
  if (power == 0) return 1;

  int half = powerOptimal(base, power ~/ 2);

  if (power % 2 == 0) {
    return half * half;
  } else {
    return base * half * half;
  }
}