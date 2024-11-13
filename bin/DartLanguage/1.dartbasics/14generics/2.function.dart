T add<T extends num>(T a, T b) {
  return (a + b) as T; // This assumes T supports + operation.
}

void main() {
  print(add<int>(1, 2)); // Output: 3
  print(add<double>(1.5, 2.5)); // Output: 4.0
}
