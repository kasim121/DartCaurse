Stream<int> asyncGenerateNumbers() async* {
  await Future.delayed(Duration(seconds: 1)); // Simulate async work
  yield 1; // Produces the value 1
  await Future.delayed(Duration(seconds: 1));
  yield 2; // Produces the value 2
  await Future.delayed(Duration(seconds: 1));
  yield 3; // Produces the value 3
}

void main() async {
  await for (var number in asyncGenerateNumbers()) {
    print(number); // Output: 1, 2, 3 (with a 1-second delay between)
  }
}
