// File: reverse_word_in_string.dart
//
// PROBLEM:
// Given a string containing multiple words,
// reverse ONLY the order of the words,
// not the characters inside each word.
//
// Example:
// Input:  "hello world from dart"
// Output: "dart from world hello"
// ---------------------------------------------------------------

void main() {
  String input = "hello world from dart";

  print("Input: $input\n");

  print("Brute Force Output: ${reverseWordsBruteForce(input)}");
  print("Optimized (split + reverse) Output: ${reverseWordsOptimized(input)}");
}

// ---------------------------------------------------------------
// 1️⃣ BRUTE FORCE APPROACH (Manual loop + building result)
// Time Complexity:    O(n²) → due to += string concatenation
// Space Complexity:   O(n)
// ---------------------------------------------------------------
String reverseWordsBruteForce(String s) {
  List<String> words = s.split(" ");   // ["hello", "world", "from", "dart"]
  String result = "";

  // BEHIND-THE-SCENES TRACE:
  //
  // words = ["hello","world","from","dart"]
  //
  // Loop backwards:
  // i = 3 → result = "" + "dart" = "dart"
  // i = 2 → result = "dart" + " from" = "dart from"
  // i = 1 → result = "dart from" + " world" = "dart from world"
  // i = 0 → result = "dart from world" + " hello" = "dart from world hello"

  for (int i = words.length - 1; i >= 0; i--) {
    result += words[i];          // add word

    if (i != 0) {
      result += " ";             // add space between words
    }
  }

  return result;  // "dart from world hello"
}

// ---------------------------------------------------------------
// 2️⃣ OPTIMIZED APPROACH (split → reverse → join)
// Time Complexity:    O(n)
// Space Complexity:   O(n)
// ---------------------------------------------------------------
String reverseWordsOptimized(String s) {
  // BEHIND-THE-SCENES TRACE:
  //
  // s.split(" ") →
  // ["hello","world","from","dart"]
  //
  // reversed →
  // ["dart","from","world","hello"]
  //
  // join(" ") →
  // "dart from world hello"

  return s.split(" ").reversed.join(" ");
}
