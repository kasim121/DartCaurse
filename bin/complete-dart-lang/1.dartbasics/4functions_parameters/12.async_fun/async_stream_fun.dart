Stream<int> generateNumbers() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(Duration(seconds: 1)); // Simulate delay
    yield i; // Emit a value
  }
}

void main() async {
  print("Starting number generation...");
  await for (var number in generateNumbers()) {
    print("Generated number: $number"); // Output: Generated numbers 1 to 5
  }
}
