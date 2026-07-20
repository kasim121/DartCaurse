/*
BITWISE & SHIFT OPERATORS (INTERVIEW)

What it is:
Operate on individual bits of integers:
<< (left shift), >> (right shift), & | ^ ~ (AND, OR, XOR, NOT).

Why it matters:
Used in flags, permissions, low-level optimizations, and some DSA tricks
(check/set bit, multiply/divide by powers of 2).

Common Q&A:
- a << k  → multiply by 2^k.  2 << 3 = 16.
- a >> k  → divide by 2^k (integer). 32 >> 4 = 2.
- a & b   → bit AND (both 1 → 1). Used to check if bit is set.
- a | b   → bit OR  (either 1 → 1). Used to set bits.
- a ^ b   → bit XOR (different → 1). Used to toggle bits.
- ~a      → bitwise NOT → -(a + 1) in Dart for integers.
*/

void main() {
  // --- Shift operators ---
  print('2 << 3 = ${2 << 3}'); // 16  (2 * 2^3)
  print('32 >> 4 = ${32 >> 4}'); // 2   (32 / 2^4)

  // --- Bitwise AND, OR, XOR ---
  const a = 12; // 1100
  const b = 10; // 1010
  print('\na = $a (${a.toRadixString(2).padLeft(4, '0')})');
  print('b = $b (${b.toRadixString(2).padLeft(4, '0')})');
  print('a & b = ${a & b}'); // 8  (1000)
  print('a | b = ${a | b}'); // 14 (1110)
  print('a ^ b = ${a ^ b}'); // 6  (0110)

  // --- Bitwise NOT ---
  print('\n~5 = ${~5}'); // -6

  // --- Practical: check if bit i is set ---
  const flags = 10; // binary 1010 — bits 1 and 3 are set
  const bitToCheck = 3;
  final isSet = (flags & (1 << bitToCheck)) != 0;
  print('\nflags = ${flags.toRadixString(2)}');
  print('Is bit $bitToCheck set? $isSet');

  // --- Practical: toggle a bit ---
  final toggled = flags ^ (1 << 1);
  print('Toggle bit 1: ${toggled.toRadixString(2).padLeft(4, '0')}');
}
