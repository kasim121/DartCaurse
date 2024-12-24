void main() {
  int num = 10;
  var res = sumOfNaturalNumbers(num);
  print(res);
}

sumOfNaturalNumbers(int n) {
  if (n == 0) {
    return 0;
  }
  return n + sumOfNaturalNumbers(n - 1);
}
