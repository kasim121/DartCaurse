void main() {
  int a = 5;
  int b = 10;

  a = a ^ b;
  b = a ^ b;
  a = a ^ b;

  print("a = $a, b = $b");
}
