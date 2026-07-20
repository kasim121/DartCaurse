/*
MODULO OPERATOR % (INTERVIEW)

What it is:
Returns the remainder after integer division: a % b.

Why it matters:
Used for even/odd checks, cycling through indices, hash buckets,
and many algorithm patterns (circular arrays, FizzBuzz, etc.).

Common Q&A:
- 10 % 3 == 1  (10 = 3*3 + 1)
- n % 2 == 0   → even; n % 2 == 1 → odd.
- Negative numbers: -7 % 3 == 2 in Dart (sign follows dividend).
- a % b is NOT the same as a.remainder(b) for negative operands.
- Common use: index = (index + 1) % length for circular navigation.
*/

void main() {
  print('10 % 3 = ${10 % 3}'); // 1
  print('17 % 5 = ${17 % 5}'); // 2

  // --- Even / odd ---
  for (final n in [4, 7, 12]) {
    final parity = n % 2 == 0 ? 'even' : 'odd';
    print('$n is $parity');
  }

  // --- Circular index (wrap around) ---
  const items = ['A', 'B', 'C'];
  var index = 0;
  print('\nCircular traversal:');
  for (var step = 0; step < 7; step++) {
    print('step $step → ${items[index]}');
    index = (index + 1) % items.length;
  }

  // --- Extract last digit ---
  final number = 12345;
  print('\nLast digit of $number: ${number % 10}');

  // --- Negative modulo (interview nuance) ---
  print('\n-7 % 3 = ${-7 % 3}'); // 2 (Dart: result sign matches dividend)
  print('-7.remainder(3) = ${(-7).remainder(3)}'); // -1
}
