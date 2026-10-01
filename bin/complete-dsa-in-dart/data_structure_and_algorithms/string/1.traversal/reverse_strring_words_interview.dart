// File: reverse_words_interview.dart

// ============================================================
// REVERSE WORDS IN A STRING
// ============================================================
//
// Problem:
// Reverse the order of words in a string.
//
// Example:
// Input  : "hello world from dart"
// Output : "dart from world hello"
//
// ============================================================
// APPROACHES
// ============================================================
//
// 1. Brute Force (Reverse Traversal)
// 2. Better (Reverse Traversal + StringBuffer)
// 3. Built-in Methods
//
// ============================================================

void main() {
  String input = "hello world from dart";

  print("Input     : $input");

  print("Brute     : ${reverseWordsBrute(input)}");

  print("Better    : ${reverseWordsBetter(input)}");

  print("Built-in  : ${reverseWordsBuiltIn(input)}");
}

// ============================================================
// 1. BRUTE FORCE
// ============================================================
//
// Pattern:
// Reverse Traversal
//
// Why this approach?
// - Easy to understand.
// - Natural first solution.
// - Good for explaining the logic.
//
// Why is it not better?
// - Uses '+' for string concatenation.
// - Every concatenation creates a new string.
// - Inefficient for large inputs.
//
// Time Complexity : O(n²)
// Space Complexity: O(n)
// ============================================================

String reverseWordsBrute(String s) {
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

// ============================================================
// 2. BETTER
// ============================================================
//
// Pattern:
// Reverse Traversal + StringBuffer
//
// Why this approach?
// - Uses StringBuffer.
// - Avoids repeated string creation.
// - More efficient than brute force.
//
// Why is it not optimal?
// - Still creates a list of words.
// - Requires O(n) extra space.
//
// Time Complexity : O(n)
// Space Complexity: O(n)
// ============================================================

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

// ============================================================
// 3. BUILT-IN METHODS
// ============================================================
//
// Pattern:
// Library Functions
//
// Why this approach?
// - Very short and readable.
// - Uses Dart's built-in methods.
// - Common in production code.
//
// Why is it not the best interview approach?
// - Hides the implementation.
// - Does not demonstrate algorithmic thinking.
//
// Time Complexity : O(n)
// Space Complexity: O(n)
// ============================================================

String reverseWordsBuiltIn(String s) {
  return s.split(" ").reversed.join(" ");
}