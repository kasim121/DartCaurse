/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"BigInt is for very large whole numbers that normal int cannot hold safely.

In Dart, int is fast and enough for normal app values like age, count, id.
But int has a limit. If number becomes extremely large, like cryptography values,
huge factorials, or some billing math with very big integers, int is not enough.

That is why BigInt came. BigInt has no fixed small limit like int.
I can create it using BigInt.parse('very long number') or BigInt.from(n).
I can still do +, -, *, division with it.

But BigInt is slower than int, so I do not use it everywhere.
In normal Flutter screens, int is fine.
I use BigInt only when I know the number can go beyond int range.

So I justify it like this:
int = fast and limited.
BigInt = unlimited size but slower.
Choose based on data size, not habit."
==========================================================
*/

/*
BigInt (INTERVIEW)

What it is:
BigInt represents arbitrary-precision integers — no fixed 64-bit limit.

Why it matters:
int overflows on very large numbers. BigInt handles cryptography,
factorials, large combinatorics, and competitive programming edge cases.

Common Q&A:
- Default integer type is int (fast, 64-bit on native platforms).
- Use BigInt.parse('999...') or BigInt.from(n) to create values.
- Arithmetic: +, -, *, ~/ (int division), % work like int.
- BigInt is slower than int — use only when needed.
- One-liner: "int is fast and limited; BigInt is unlimited but slower."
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
