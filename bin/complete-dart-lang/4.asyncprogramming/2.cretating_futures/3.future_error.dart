void main() {
  // A Future that completes successfully after 2 seconds.
  Future.delayed(Duration(seconds: 2), () => "Hello, Dart!").then((value) {
    print("Future completed with: $value");
  }).catchError((error) {
    print("Caught an error: $error");
  });

  // A Future that completes with an error.
  Future.error("Something went wrong!").catchError((error) {
    print("Caught an error: $error");
  });
}
