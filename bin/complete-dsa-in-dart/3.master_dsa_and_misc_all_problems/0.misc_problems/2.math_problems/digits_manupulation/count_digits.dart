void main() {
  int n = 21313;
  print(getLastDigit(n));
}

int getLastDigit(int n) {
  int count = 0;
  while (n > 0) {
    int lastDigit = n % 10;
    count = count + lastDigit;
    n ~/= 10;
  }

  return count;
}
