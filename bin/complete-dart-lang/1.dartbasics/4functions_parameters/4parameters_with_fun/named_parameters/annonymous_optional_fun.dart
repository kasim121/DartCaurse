void main() {
  String s = "John";
  // int age = 30;
  int? age;
  var res = annonymousFun(s, age);
  print(res);
}

var annonymousFun = (String name, [int? age]) {
  return age != null ? "your name $name and you are $age" : name;
};
