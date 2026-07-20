/*
UNARY OPERATORS (INTERVIEW)

What it is:
Operators that work on a single operand:
++ -- (increment/decrement), - (negate), ! (logical NOT), ~ (bitwise NOT).

Why it matters:
Pre vs post increment is a classic trick question. Know evaluation order.

Common Q&A:
- ++a (pre):  increment first, then use value.
- a++ (post): use value first, then increment.
- !true → false (boolean flip).
- ~n in Dart: bitwise NOT → result is -(n + 1). Example: ~5 == -6.
- Avoid complex expressions like x++ + ++x in real code.
*/

void main() {
  // --- Pre-increment / pre-decrement ---
  int a = 5;
  print('++a = ${++a}'); // 6, a is now 6

  int b = 5;
  print('--b = ${--b}'); // 4, b is now 4

  // --- Post-increment / post-decrement ---
  int c = 5;
  print('c++ = ${c++}'); // prints 5, c becomes 6
  print('c after post-increment: $c');

  int d = 5;
  print('d-- = ${d--}'); // prints 5, d becomes 4

  // --- Unary minus (negation) ---
  int x = 10;
  print('\n-x = ${-x}'); // -10

  // --- Logical NOT ---
  bool isActive = true;
  print('!isActive = ${!isActive}'); // false

  // --- Bitwise NOT ---
  int n = 5; // binary: ...0101
  print('~5 = ${~n}'); // -6  (formula: -(n + 1))

  // --- Classic interview trap ---
  int p = 5;
  int result = p++ + ++p;
  print('\nExpression: p++ + ++p where p=5');
  print('Result: $result'); // 5 + 7 = 12
  print('Final p: $p'); // 7
}
