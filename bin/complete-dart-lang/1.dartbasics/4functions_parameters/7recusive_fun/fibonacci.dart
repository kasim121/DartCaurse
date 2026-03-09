import '../../../../complete-dsa-in-dart/dsa_with_pattern/5.recursion/fibonacci.dart';

void main() {
  int num = 5;

  var res = fibonacci(num);
  print(res);
}

int factorial(int n) {
  if (n <= 1) {
    return n;
  }
  return fibonacci(n - 1) + fibonacci(n - 2);
}
