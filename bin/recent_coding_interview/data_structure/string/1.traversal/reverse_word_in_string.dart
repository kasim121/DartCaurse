// File: reverse_words_interview.dart

// PATTERN:
// 1. Brute Force (String Concatenation)
// 2. Traversal + Reverse (split + reversed) ⭐

// PROBLEM:
// Reverse order of words in a string.
//
// Example:
// "hello world from dart"
// → "dart from world hello"

void main() {
  String input = "hello world from dart";

  print("Input        : $input");
  print("Brute Force  : ${reverseWordsBruteForce(input)}");
  print("Optimized    : ${reverseWordsOptimized(input)}");
}

// ============================================================
// 🎯 INTERVIEW FLOW
// ============================================================

// 1️⃣ Understanding:
// "We reverse word order, not characters."

// 2️⃣ Brute Force:
// "Split + loop backward + build string → O(n²)"

// 3️⃣ Optimal ⭐:
// "Use split + reverse + join → O(n)"


// ============================================================
// 1️⃣ BRUTE FORCE
// Pattern: String Traversal
// Time: O(n²)
// ============================================================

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


// ============================================================
// 2️⃣ OPTIMAL ⭐
// Pattern: Traversal + Reverse
// Time: O(n)
// ============================================================

String reverseWordsOptimized(String s) {
  return s.split(" ").reversed.join(" ");
}