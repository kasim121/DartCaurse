void main() {
  int n = 12345;
  int count = 0;

  while (n > 0) {
    count++;
    n ~/= 10;
  }

  print(count);
}