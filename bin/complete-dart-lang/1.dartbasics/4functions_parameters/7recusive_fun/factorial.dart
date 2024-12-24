void main() {
  int num = 5;
  var res = factorial(num);
  print(res);
}

int factorial(int n) {
  if (n <= 1) {
    return 1;
  }
  return n * factorial(n - 1);
}
