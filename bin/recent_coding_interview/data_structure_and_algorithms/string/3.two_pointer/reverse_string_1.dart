// File: reverse_string_interview.dart

// ============================================================
// 🎯 PROBLEM:
// Reverse a string.
//
// Example:
// "hello" → "olleh"
// ============================================================

void main() {

  String input = "hello";

  print("Input      : $input");

  print("Brute      : ${reverseBrute(input)}");

  print("Better     : ${reverseBetter(input)}");

  print("Optimized  : ${reverseOptimized(input)}");
}

///////////////////////////////////////////////////////////////
// 🔴 1. BRUTE FORCE → O(n²)
//
// Uses string concatenation (+)
// Creates new string repeatedly
///////////////////////////////////////////////////////////////

String reverseBrute(String s) {

  String result = "";

  for (int i = s.length - 1; i >= 0; i--) {

    result += s[i];
  }

  return result;
}

///////////////////////////////////////////////////////////////
// 🟡 2. BETTER → O(n)
//
// Uses built-in methods:
// split + reversed + join
///////////////////////////////////////////////////////////////

String reverseBetter(String s) {

  return s.split("").reversed.join();
}

///////////////////////////////////////////////////////////////
// 🟢 3. OPTIMIZED → O(n)
//
// Uses Two Pointer approach
// Space: O(n) because of split list
///////////////////////////////////////////////////////////////

String reverseOptimized(String s) {

  List<String> chars = s.split("");

  int left = 0;

  int right = chars.length - 1;

  while (left < right) {

    // Swap characters
    String temp = chars[left];

    chars[left] = chars[right];

    chars[right] = temp;

    left++;

    right--;
  }

  return chars.join("");
}