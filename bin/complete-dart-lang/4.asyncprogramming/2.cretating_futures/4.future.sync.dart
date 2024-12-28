void main() {
  Future.sync(() {
    print("Synchronous computation");
    return 42;
  }).then((value) {
    print("Result: $value");
  });
}
