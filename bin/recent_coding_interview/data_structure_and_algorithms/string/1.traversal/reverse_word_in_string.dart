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

// File: trace_reverse_words_bruteforce.dart

void main() {
  String input = "hello world from dart";

  String result = reverseWordsBruteForce(input);

  print(result); // Final Output: dart from world hello
}

String reverseWordsBruteForce(String s) {
  List<String> words = s.split(" ");
  String result = "";

  // Initial:
  // s = "hello world from dart"
  // words = ["hello", "world", "from", "dart"]
  // result = ""

  for (int i = words.length - 1; i >= 0; i--) {

    // ==================================================
    // ITERATION 1
    // i = 3 → words[3] = "dart"
    // ==================================================

    result += words[i];
    // result = "dart"

    if (i != 0) { // 3 != 0 → true
      result += " ";
      // result = "dart "
    }

    // ==================================================
    // ITERATION 2
    // i = 2 → words[2] = "from"
    // ==================================================

    result += words[i];
    // result = "dart from"

    if (i != 0) { // 2 != 0 → true
      result += " ";
      // result = "dart from "
    }

    // ==================================================
    // ITERATION 3
    // i = 1 → words[1] = "world"
    // ==================================================

    result += words[i];
    // result = "dart from world"

    if (i != 0) { // 1 != 0 → true
      result += " ";
      // result = "dart from world "
    }

    // ==================================================
    // ITERATION 4
    // i = 0 → words[0] = "hello"
    // ==================================================

    result += words[i];
    // result = "dart from world hello"

    if (i != 0) { // 0 != 0 → false
      // NO space added
    }
  }

  // Final:
  // result = "dart from world hello"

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
