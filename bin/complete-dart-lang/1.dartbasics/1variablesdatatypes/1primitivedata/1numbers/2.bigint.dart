/*
INT vs BIGINT — SIMPLE INTERVIEW EXPLANATION
===========================================

INT
---
Definition (say this):
"int is a fixed-size integer used for normal whole-number calculations."

Key points:
• Fast
• Limited size (64-bit)
• Default integer type in Dart

Example:
*/
// int age = 25;
// int total = 100 + 200;

/*
BIGINT
------
Definition (say this):
"BigInt is used for very large whole numbers that cannot fit into int."

Key points:
• No size limit
• Slower than int
• Used only when overflow is possible

Example:
*/
// BigInt bigNumber = BigInt.parse('123456789012345678901234567890');
// BigInt doubled = bigNumber * BigInt.from(2);

/*
WHEN TO USE WHICH (ONE LINE)
----------------------------
Use int for normal calculations.
Use BigInt only when numbers are too large for int.

INTERVIEW ONE-LINER (PERFECT ANSWER)
------------------------------------
"int is fast and limited, BigInt is unlimited but slower."
*/


void main() {
  BigInt veryLargeNumber = BigInt.parse('123456789012345678901234567890');
  print('veryLargeNumber $veryLargeNumber');
  BigInt anotherLargeNumber = BigInt.from(1234567890);
  print('anotherLargeNumber $anotherLargeNumber');
  // Adding two BigInt numbers
  BigInt sum = veryLargeNumber + anotherLargeNumber;
  print('Sum: $sum');

  // Multiplying BigInt numbers
  BigInt product = veryLargeNumber * anotherLargeNumber;
  print('Product: $product');
}
