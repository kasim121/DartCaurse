void main() {
  String name = "John";
  //int age = 20;
  int? id = 10;
  //int? age;
  var res = namedFun(str: name, id: id); //we skip age because of optional
  print(res);
}

String namedFun({String? str, int? age, int? id}) {
  return "$age $str $id";
}
