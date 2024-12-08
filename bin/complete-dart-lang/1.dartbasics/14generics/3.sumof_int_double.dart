T add1<T extends num>(T a, T b) {
  return a + b
      as T; // a and b are guaranteed to be of type num or its subclass.
}

T add2<T>(T a, T b) {
  if (a is int && b is int) {
    return (a + b) as T;
  } else if (a is double && b is double) {
    return (a + b) as T;
  } else if (a is String && b is String) {
    return (a + b) as T;
  } else {
    throw UnsupportedError(
        'Addition is not supported for type ${a.runtimeType}');
  }
}

void main() {
  print(add1<int>(2, 3)); // Output: 5
  print(add1<double>(2.5, 3.5)); // Output: 6.0
  print(add2<String>('Hello, ', 'world!')); // Output: Hello, world!
}
