import 'dart:math';

void main() {
  int a = 10, b = 20;
  int n = 12345;

  print("Swap using temp: ${swapUsingTemp(a, b)}");
  print("Swap without temp: ${swapWithoutTemp(a, b)}");
  print("Swap using XOR: ${swapUsingXor(a, b)}");
  print("Swap using Dart list: ${swapUsingList(a, b)}");
  print("Swap first & last digit: ${swapFirstLastDigit(n)}");
}

/// 1️⃣ Swap using temporary variable (BEST for production)
List<int> swapUsingTemp(int a, int b) {
  int temp = a;
  a = b;
  b = temp;
  return [a, b];
}

/// 2️⃣ Swap without temp (math-based)
List<int> swapWithoutTemp(int a, int b) {
  a = a + b;
  b = a - b;
  a = a - b;
  return [a, b];
}

/// 3️⃣ Swap using XOR (DSA concept)
List<int> swapUsingXor(int a, int b) {
  a = a ^ b;
  b = a ^ b;
  a = a ^ b;
  return [a, b];
}

/// 4️⃣ Swap using Dart idiomatic approach
List<int> swapUsingList(int a, int b) {
  return [b, a];
}

/// 5️⃣ Swap first and last digit of a number
int swapFirstLastDigit(int n) {
  int digits = n.toString().length;
  int last = n % 10;

  int first = n;
  while (first >= 10) {
    first ~/= 10;
  }

  int middle = (n % pow(10, digits - 1).toInt()) ~/ 10;

  return last * pow(10, digits - 1).toInt()
      + middle * 10
      + first;
}