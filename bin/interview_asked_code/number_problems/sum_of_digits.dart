// File: sum_of_digits.dart
// PATTERN: Mathematical Pattern
//
// PROBLEM:
// Find the sum of digits of a number.

void main() {
  print(sumOfDigitsBruteForce(1234));  // 10
  print(sumOfDigitsOptimized(987));    // 24
}

// --------------------------------------------------------------
// BRUTE FORCE (Convert to string)
// Time Complexity: O(n)
// --------------------------------------------------------------
int sumOfDigitsBruteForce(int num) {
  int sum = 0;
  for (var digit in num.toString().split("")) {
    sum += int.parse(digit);
  }
  return sum;
}

// --------------------------------------------------------------
// OPTIMIZED (Math pattern using modulo)
// Time Complexity: O(log n)
// --------------------------------------------------------------
int sumOfDigitsOptimized(int num) {
  int sum = 0;
  while (num > 0) {
    sum += num % 10;
    num ~/= 10;
  }
  return sum;
}
