Iterable<int> generateEvenNumbers() sync* {
  yield 2;
  yield 4;
}

Iterable<int> generateAllNumbers() sync* {
  yield 1; // Produces the value 1
  yield* generateEvenNumbers(); // Delegates to another generator
  yield 5; // Produces the value 5
}

void main() {
  var numbers = generateAllNumbers();
  for (var number in numbers) {
    print(number); // Output: 1, 2, 4, 5
  }
}
