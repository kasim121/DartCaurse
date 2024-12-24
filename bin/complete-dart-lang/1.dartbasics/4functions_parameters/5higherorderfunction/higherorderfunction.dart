// // Higher-Order Functions:
// // Functions that accept other functions as parameters or return functions.
// int operation(int inputA, int inputB, int Function(int, int) result) {
//   return result(inputA, inputB);
// }

int higherOrderFun(int i, int j, int Function(int a, int b) fun) {
  return fun(i, j);
}

void main() {
  int a = 10;
  int b = 20;
  var res = higherOrderFun(a, b, add);
  print(res);
}

int add(int a, int b) => a + b;
