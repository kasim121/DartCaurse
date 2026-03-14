// Arrow Functions (Fat Arrow Functions):
// The fat arrow is a short syntax used to write a function with a single expression.
void main() {
  // ignore: prefer_function_declarations_over_variables
  var greet = () => print('Hello, world!');

  greet(); // Call the arrow function

  String name = "John";
  int age = 20;
  var res = arrowFun(name, age);
  print(res);
}

var arrowFun = (String name, int age) => "You are $name and your are $age old.";
