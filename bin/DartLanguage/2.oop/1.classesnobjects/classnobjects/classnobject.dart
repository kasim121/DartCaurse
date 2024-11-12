void main() {
  var obj = Student("Virat");
  obj._name =
      "Kohli"; // here you can change the calue of object if you have not initialized the
  print(obj.name);

  /// Now here you change the
}

class Student {
  //filed
  String _name;

  //constructor

  Student(this._name) {
    print(_name);
  }

  //setter
  void set name(String n) => _name = n;

  //getter
  String get name => _name;
}
