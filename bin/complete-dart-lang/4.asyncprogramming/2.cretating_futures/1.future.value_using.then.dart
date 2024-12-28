void main() {
  Future<int> futureValue = Future.value(42);
  futureValue.then((value) {
    print("Future completed with value: $value");
  });
}
