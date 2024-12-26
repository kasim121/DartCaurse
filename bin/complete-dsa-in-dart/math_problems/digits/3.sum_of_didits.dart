void main() {
  int number = 123456;

  int count = countDigits(number);

  print('Number of digits in $number: $count');
}

int countDigits(int number) {
  if (number == 0) return 1;

  int countSum = 0;

  while (number > 0) {
    int digit = number % 10;
    countSum = countSum + digit;
    number ~/= 10;
  }

  return countSum;
}
