void main() {
  int n = 21313;
  print(getLastDigit(n));
}

int getLastDigit(int n) {
  int lastDigit = n % 10;
  return lastDigit;
}
