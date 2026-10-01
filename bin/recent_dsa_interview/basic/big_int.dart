/*
==========================================================
SPEAKING ANSWER

WHAT IS BIGINT
BigInt stores whole numbers of any size.
We use it when the number can be larger than a normal int.

Interview:
"int has a limit. BigInt does not.
I parse a big string and then add or multiply."
==========================================================
*/

void main() {
  final huge = BigInt.parse('123456789012345678901234567890');
  print(huge);
  print(huge * BigInt.from(2));
}
