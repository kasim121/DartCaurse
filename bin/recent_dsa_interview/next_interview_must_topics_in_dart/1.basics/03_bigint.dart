/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================

int — Definition
“int is Dart’s normal built-in type for storing whole numbers. We use it for regular integer values and calculations.

BigInt — Definition
“BigInt is a specialized Dart class used for exact arithmetic with very large whole numbers. We use it when arbitrary-precision calculations are required, such as cryptography or large mathematical calculations.

*/

void main() {
  // --- int limit (approximate) ---
  const maxInt = 9223372036854775807; // 2^63 - 1
  print('max int: $maxInt');

  // --- BigInt from string (common for huge numbers) ---
  final huge = BigInt.parse('123456789012345678901234567890');
  print('\nBigInt: $huge');

  // --- BigInt arithmetic ---
  final a = BigInt.parse('999999999999999999999');
  final b = BigInt.from(2);

  print('a + b  = ${a + b}');
  print('a * b  = ${a * b}');
  print('a ~/ b = ${a ~/ b}');

  // --- Practical: factorial grows fast ---
  print('\nFactorial of 50:');
  print(factorial(50));

  // --- Convert back to int (only if it fits) ---
  final small = BigInt.from(42);
  print('\nBigInt 42 as int: ${small.toInt()}');
}

BigInt factorial(int n) {
  var result = BigInt.one;
  for (var i = 2; i <= n; i++) {
    result *= BigInt.from(i);
  }
  return result;
}
