void main() {
  int number = 12366456;

  int count = countDigits(number);

  print('Number of digits in $number: $count');
}

int countDigits(int number) {
  int count = 0;

  while (number > 0) {
    number ~/= 10;
    count++;
  }

  return count;
}
