// File: reverse_words_interview.dart

// ============================================================
// 🎯 PROBLEM:
// Reverse the order of words in a string.
//
// Example:
// Input  : "hello world from dart"
// Output : "dart from world hello"
//
// ============================================================

void main() {
  String input = "hello world from dart";

  print("Input        : $input");

  print("\n--- BRUTE ---");
  print("Brute        : ${reverseWordsBruteForce(input)}");

  print("\n--- BETTER ---");
  print("Better       : ${reverseWordsBetter(input)}");

  print("\n--- OPTIMAL ---");
  print("Optimal      : ${reverseWordsOptimized(input)}");
}

///////////////////////////////////////////////////////////////
// 🔴 1. BRUTE FORCE → O(n²)
//
// Uses string concatenation (+)
// Creates new string repeatedly
///////////////////////////////////////////////////////////////

String reverseWordsBruteForce(String s) {
  List<String> words = s.split(" ");
  String result = "";

  for (int i = words.length - 1; i >= 0; i--) {
    result += words[i];

    if (i != 0) {
      result += " ";
    }
  }

  return result;
}

///////////////////////////////////////////////////////////////
// 🟡 2. BETTER → O(n)
//
// Uses StringBuffer to avoid repeated string creation
///////////////////////////////////////////////////////////////

String reverseWordsBetter(String s) {
  List<String> words = s.split(" ");
  StringBuffer sb = StringBuffer();

  for (int i = words.length - 1; i >= 0; i--) {
    sb.write(words[i]);

    if (i != 0) {
      sb.write(" ");
    }
  }

  return sb.toString();
}

///////////////////////////////////////////////////////////////
// 🟢 3. OPTIMAL → O(n)
//
// Uses built-in methods: split + reversed + join
// Clean and concise
///////////////////////////////////////////////////////////////

String reverseWordsOptimized(String s) {
  return s.split(" ").reversed.join(" ");
}
