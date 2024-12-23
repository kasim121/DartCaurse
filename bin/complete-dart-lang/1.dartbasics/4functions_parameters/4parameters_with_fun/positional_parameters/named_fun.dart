void main() {
  String name = "John";
  int age = 20;
  int id = 001;
  //int? age;
  var res = namedFun(name, age, id);
  //var res = namedFun(name);
  print(res);
}

String namedFun(String str, [int? age, int? id]) {
  return "hello $str,  $age $id";
}
/*
Why You Can't Start with Optional Arguments:
In Dart, you cannot start a function with optional parameters. 
Dart requires all required parameters to come first, followed by optional parameters. 
If you want to define a function where some parameters are optional, they should follow the required ones.

If You Try to Define Like This:

String namedFun([String? str], int? age) {
  return "hello $str age $age";
}
This will result in a compilation error because the required parameter (age) is placed after the optional parameter (str), which violates Dart's function parameter rules.

Summary:
Required parameters must come before optional parameters in Dart function signatures.
You can start by defining required parameters and then define optional ones (either positional [ ] or named { }).


*/
