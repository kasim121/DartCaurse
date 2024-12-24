T add<T extends num>(T a, T b) {
  return (a + b) as T;
}

void main() {
  int a = 10;
  int b = 20;
  var res = add(a, b);
  print(res);
}
