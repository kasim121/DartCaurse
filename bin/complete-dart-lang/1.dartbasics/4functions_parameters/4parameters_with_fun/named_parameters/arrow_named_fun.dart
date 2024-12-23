void main() {
  String name = "John";
  int age = 21;
  var res = arrowFun(name, age);
  print(res);
}

var arrowFun = (String name, [int? age]) =>
    age != null ? "Your name is $name and you are $age old." : name;
