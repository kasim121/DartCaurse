class Singleton {
  Singleton._internal();
  static final Singleton _instance = Singleton._internal();
  factory Singleton() {
    return _instance;
  }
}

void main() {
  var obj1 = Singleton();
  var obj2 = Singleton();
  print(obj1 == obj2);
}
