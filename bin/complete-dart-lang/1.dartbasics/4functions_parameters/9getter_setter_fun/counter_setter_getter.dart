class Counter {
  int _count = 0;

  set setCounterIncrement(int num) {
    if (num > 0) {
      _count = num;
    } else {
      print("error");
    }
  }

  int get getCounter => _count;
}

void main() {
  var obj = Counter();
  obj.setCounterIncrement = 100;
  print(obj.getCounter);
}