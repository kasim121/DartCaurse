// ===============================================================
// 🔹 DSA MODULO — BASIC
// File: 1.basic/4.dsa_modulo.dart
// ===============================================================

void main() {
  // We are NOT printing — just understanding using comments
}


// ============================================================
// CASE 1: numerator < denominator (SMALL % BIG)
// ============================================================

// Example:
// 2 % 5

// Can we remove a group of 5 from 2? → NO
// So nothing is removed

// 👉 Answer = 2

// More examples:
// 3 % 10 = 3
// 1 % 100 = 1


// ============================================================
// CASE 2: numerator == denominator
// ============================================================

// Example:
// 5 % 5

// Remove one full group of 5 → nothing left

// 👉 Answer = 0

// More examples:
// 10 % 10 = 0
// 7 % 7 = 0


// ============================================================
// CASE 3: numerator > denominator (BIG % SMALL)
// ============================================================

// Example:
// 7 % 5

// Remove one group of 5 → left = 2

// 👉 Answer = 2

// More examples:
// 12 % 5 = 2   (10 removed, 2 left)
// 14 % 4 = 2   (12 removed, 2 left)


// ============================================================
// CASE 4: multiple of denominator
// ============================================================

// Example:
// 20 % 5

// Remove 5 + 5 + 5 + 5 → nothing left

// 👉 Answer = 0

// More examples:
// 15 % 3 = 0
// 100 % 10 = 0


// ============================================================
// CASE 5: numerator = 0
// ============================================================

// Example:
// 0 % 5

// Nothing to divide

// 👉 Answer = 0


// ============================================================
// CASE 6: denominator = 1
// ============================================================

// Example:
// 7 % 1

// Everything divisible by 1 → nothing left

// 👉 Answer = 0

// More examples:
// 100 % 1 = 0


// ============================================================
// CASE 7: rotation use-case (MOST IMPORTANT)
// ============================================================

// Example:
// n = 5, k = 12

// 12 % 5 = 2

// Why?
// Remove 5 + 5 = 10 → left = 2

// 👉 Rotate 12 times = rotate 2 times


// ============================================================
// FINAL RULE (REMEMBER THIS ONLY)
// ============================================================

// a % b = remainder after removing full groups of b from a

// Shortcut:
// if (a < b) → answer = a
// if (a == b) → answer = 0
// if (a > b) → answer = remainder