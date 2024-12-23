/*

In Dart, an anonymous method (also known as a lambda function or arrow function) is a function that does not have a name.
It can be assigned to a variable, passed as an argument, or returned from another function.
This is particularly useful for creating short, inline functions.
*/
void main() {
  greet(); // Call the anonymous function
// Anonymous Functions
  // var list = ['Apple', 'Banana', 'Cherry'];
  // list.forEach((item) {
  //   print(item);
  // });
  var result = greetUser("Good Morning!");
  print(result);

  String name = "John";
  int age = 30;
  var result1 = annonymousFun(name, age);
  print(result1);
}

var greet = () {
  print('Hello, world!');
};

//annonymous
var greetUser = (String str) {
  //print("Hello $str"); // however, there’s no return statement, so the function implicitly returns null.
  return "Hello $str"; //not it wi
};
//arrow
var greetUser1 = (String s) =>
    "hello $s"; // =>  in arrow fun {} and return will be replced by => and is called arrow fun
var annonymousFun = (String name, int age) {
  return "hello $name your $age years old.";
};
