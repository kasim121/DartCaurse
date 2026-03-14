/*

An anonymous function is a function without a name.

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
