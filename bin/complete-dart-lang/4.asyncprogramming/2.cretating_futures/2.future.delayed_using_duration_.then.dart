void main() {
  //with arrow
  Future.delayed(Duration(seconds: 2), (() => "After two second Hello World!"))
      .then((value) {
    print("Future completed with : $value");
  });

  //without arrow
  Future.delayed(Duration(seconds: 2), (() {
    return "After two second Hello World!";
  })).then((value) {
    print("Future completed with : $value");
  });
}

/*
This future immediately completes with an error, producing no valid result.
Future.error is explicitly used to create a future with an error state for testing or simulating failure scenarios.
*/
