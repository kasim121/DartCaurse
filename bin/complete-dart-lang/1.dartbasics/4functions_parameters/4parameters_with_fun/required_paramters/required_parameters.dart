void main() {
  String name = "John";
  //int age = 20;
  int? id = 10;
  //int? age;
  var res =
      namedFun(str: name, id: id); //we cant skip is as it is required parameter
  print(res);
}

String namedFun({String? str, int? age, required int? id}) {
  return "$age $str $id";
}
