// File: sum_of_digits_interview.dart

// PROBLEM:
// Find the sum of digits of a number.
//
// Example:
// 1234 → 1 + 2 + 3 + 4 = 10

void main() {

  int num = 1234;

  print("Number: $num");

  print("Brute Force → ${sumBrute(num)}");

  print("Optimal     → ${sumOptimal(num)}");
}

// ============================================================
// 1️⃣ BRUTE FORCE (String Conversion)
// Time: O(d)
// Space: O(d)
// ============================================================

int sumBrute(int num) {

  int sum = 0;

  // Convert number to string
  for (var digit in num.toString().split("")) {

    // Convert digit back to int
    sum += int.parse(digit);
  }

  return sum;
}

// ============================================================
// 2️⃣ OPTIMAL ⭐ (Math)
// Time: O(d) = O(log n)
// Space: O(1)
// ============================================================

int sumOptimal(int num) {

  int sum = 0;

  while (num > 0) {

    // Extract last digit
    int rem = num % 10;

    // Add digit to sum
    sum += rem;

    // Remove last digit
    num ~/= 10;
  }

  return sum;
}