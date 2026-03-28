// number_operations_with_trace_comments.dart

void main() {
  int n = 12345;

  print("Input number: $n");
  print("Last digit: ${getLastDigit(n)}");
  print("After removing last digit: ${removeLastDigit(n)}");
  print("Digit count: ${countDigits(n)}");
  print("Sum of digits: ${sumOfDigits(n)}");
  print("Reversed number: ${reverseDigits(n)}");
}

/// Returns the last digit of a number
int getLastDigit(int n) {
  return n % 10;

  /*
  Trace:
  n = 12345

  12345 % 10 = 5

  Output = 5
  */
}

/// Removes the last digit of a number
int removeLastDigit(int n) {
  return n ~/ 10;

  /*
  Trace:
  n = 12345

  12345 ~/ 10 = 1234

  Output = 1234
  */
}

/// Counts how many digits are in the number
int countDigits(int n) {
  if (n == 0) return 1;

  int count = 0;

  while (n > 0) {
    count++;
    n ~/= 10;
  }

  return count;

  /*
  Trace (n = 12345)

  Step 1
  n = 12345
  count = 1
  n = 1234

  Step 2
  n = 1234
  count = 2
  n = 123

  Step 3
  n = 123
  count = 3
  n = 12

  Step 4
  n = 12
  count = 4
  n = 1

  Step 5
  n = 1
  count = 5
  n = 0

  Output = 5
  */
}

/// Returns the sum of all digits
int sumOfDigits(int n) {
  int sum = 0;

  while (n > 0) {
    sum += n % 10;
    n ~/= 10;
  }

  return sum;

  /*
  Trace (n = 12345)

  Step 1
  digit = 5
  sum = 0 + 5 = 5
  n = 1234

  Step 2
  digit = 4
  sum = 5 + 4 = 9
  n = 123

  Step 3
  digit = 3
  sum = 9 + 3 = 12
  n = 12

  Step 4
  digit = 2
  sum = 12 + 2 = 14
  n = 1

  Step 5
  digit = 1
  sum = 14 + 1 = 15
  n = 0

  Output = 15
  */
}

/// Reverses the digits of a number
int reverseDigits(int n) {
  int reversed = 0;

  while (n > 0) {
    reversed = reversed * 10 + (n % 10);
    n ~/= 10;
  }

  return reversed;

  /*
  Trace (n = 12345)

  Step 1
  digit = 5
  reversed = 0*10 + 5 = 5
  n = 1234

  Step 2
  digit = 4
  reversed = 5*10 + 4 = 54
  n = 123

  Step 3
  digit = 3
  reversed = 54*10 + 3 = 543
  n = 12

  Step 4
  digit = 2
  reversed = 543*10 + 2 = 5432
  n = 1

  Step 5
  digit = 1
  reversed = 5432*10 + 1 = 54321
  n = 0

  Output = 54321
  */
}