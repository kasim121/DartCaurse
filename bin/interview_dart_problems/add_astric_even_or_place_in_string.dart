// Add "*" after every EVEN index character
String addAsteriskEven(String s) {
  return s
      .split("")                 // "hello" → ["h","e","l","l","o"]
      .asMap()                   
      .entries
      .map((e) => e.key.isEven   // even index: 0,2,4...
          ? "${e.value}*"
          : e.value)
      .join();
}

// Add "*" after every ODD index character
String addAsteriskOdd(String s) {
  return s
      .split("")
      .asMap()
      .entries
      .map((e) => e.key.isOdd    // odd index: 1,3,5...
          ? "${e.value}*"
          : e.value)
      .join();
}

void main() {
  String input = "hello";

  print("Input     : $input");
  print("Even (*)  : ${addAsteriskEven(input)}");
  print("Odd  (*)  : ${addAsteriskOdd(input)}");
}
