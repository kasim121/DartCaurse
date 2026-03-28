void main() {
  int inputNum = 2345;
  var result = revNum(inputNum);
  print(result);
}

int revNum(int num) {
  int rev = 0;
  while (num > 0) {
    int rem = num % 10;
    rev = rev * 10 + rem;
    num = num ~/ 10;
  }
  return rev;
}
