bool isPrimeNumber(int n) {
  if (n <= 1) {
    return false;
  }

  for (int i = 2; i * i < n; i++) {
    if (n % i == 0) {
      return false;
    }
  }
  return true;
}

void main() {
  int count = 0;
  int num = 2;
  while (count < 20) {
    if (isPrimeNumber(num)) {
      print("prime number of ${count + 1} postion is  $num");
      count++;
    }

    num++;
  }
}
