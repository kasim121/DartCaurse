void main() {

  // =====================================================
  // TRUTH TABLES (FOUNDATION)
  // =====================================================

  /*
  BITWISE AND (&)
  A B | A&B
  ----+----
  0 0 |  0
  0 1 |  0
  1 0 |  0
  1 1 |  1
  */

  /*
  BITWISE OR (|)
  A B | A|B
  ----+----
  0 0 |  0
  0 1 |  1
  1 0 |  1
  1 1 |  1
  */

  /*
  BITWISE XOR (^)
  A B | A^B
  ----+----
  0 0 |  0
  0 1 |  1
  1 0 |  1
  1 1 |  0
  */

  /*
  BITWISE NOT (~)
  A | ~A
  --+---
  0 |  1
  1 |  0
  */

  // =====================================================
  // APPLYING TRUTH TABLES TO REAL NUMBERS
  // =====================================================


  // ===============================
  // BITWISE AND (&)
  // ===============================
  int x = 6; // 0110
  int y = 3; // 0011

  /*
  Bit-by-bit comparison using AND table:

  Bit position: 4 2 1
  x (6):        1 1 0
  y (3):        0 1 1
                ----
  AND result:   0 1 0

  010 -> 2
  */

  print('AND RESULT: ${x & y}'); // 2


  // ===============================
  // BITWISE OR (|)
  // ===============================
  int p = 4; // 0100
  int q = 1; // 0001

  /*
  OR table applied:

  Bit position: 4 1
  p (4):        1 0
  q (1):        0 1
                ----
  OR result:    1 1

  101 -> 5
  */

  print('OR RESULT: ${p | q}'); // 5


  // ===============================
  // BITWISE XOR (^)
  // ===============================
  int m = 5; // 0101
  int n = 3; // 0011

  /*
  XOR table applied:

  Bit position: 4 2 1
  m (5):        1 0 1
  n (3):        0 1 1
                ----
  XOR result:   1 1 0

  110 -> 6
  */

  print('XOR RESULT: ${m ^ n}'); // 6


  // ===============================
  // BITWISE NOT (~)
  // ===============================
  int z = 7; // 00000111

  /*
  NOT table applied to each bit:

  z   : 00000111
  ~z  : 11111000

  MSB = 1 → negative (two’s complement)

  Invert again:
  00000111
  Add 1:
  00001000 = 8

  Result = -8
  */

  print('NOT RESULT: ${~z}'); // -8
}
