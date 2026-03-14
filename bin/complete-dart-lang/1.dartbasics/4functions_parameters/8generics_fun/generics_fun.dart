//Generic means writing code that can work with different data types.
//A generic function is a function that works with multiple data types using a type parameter.

T add<T extends num>(T a, T b) {
  return (a + b) as T;
}

void main() {
  int a = 10;
  int b = 20;
  var res = add(a, b);
  print(res);
}
