/*
Use int for better performance with numbers within the 64-bit range.
Use BigInt when dealing with extremely large integers or if you’re uncertain about the

Using BigInt for Larger Numbers
If your number exceeds the 64-bit limit, use BigInt. BigInt can represent arbitrarily large integers, but operations might be slower than using int.

Creating a BigInt: Use BigInt.parse() or the BigInt constructor.
Operations with BigInt: You can perform arithmetic, comparisons, and other operations with BigInt.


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
