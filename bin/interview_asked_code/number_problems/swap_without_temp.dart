// File: swap_without_temp.dart
//
// PROBLEM:
// Swap two numbers WITHOUT using a temporary variable.
//
// Example:
// Input:  a = 10, b = 20
// Output: a = 20, b = 10

void main() {
  int a = 10;
  int b = 20;

  print("Before Swap: a = $a, b = $b");

  // -----------------------------------------
  // Swap using arithmetic (no temp)
  // -----------------------------------------
  // Behind-the-scenes:
  // a = 10, b = 20
  // a = a + b = 30
  // b = a - b = 30 - 20 = 10
  // a = a - b = 30 - 10 = 20

  a = a + b;
  b = a - b;
  a = a - b;

  print("After Swap:  a = $a, b = $b");
}
