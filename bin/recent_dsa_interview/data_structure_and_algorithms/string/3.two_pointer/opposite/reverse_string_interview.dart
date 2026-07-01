
// File: reverse_string_interview.dart

// ============================================================
// REVERSE A STRING
// ============================================================
//
// Problem:
// Reverse all characters in a string.
//
// Example:
// Input  : "hello"
// Output : "olleh"
//
// ============================================================
// APPROACHES
// ============================================================
//
// 1. Brute Force
// 2. Better (Built-in Methods)
// 3. Optimal (Two Pointers)
//
// ============================================================

void main() {
  String input = "hello";

  print("Input        : $input");

  print("Brute        : ${reverseBrute(input)}");

  print("Built-in     : ${reverseBuiltIn(input)}");

  print("Two Pointers : ${reverseTwoPointers(input)}");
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
// - Good for explaining the basic logic.
//
// Why is it not better?
// - Uses '+' for string concatenation.
// - Every concatenation creates a new string.
// - Inefficient for large inputs.
//
// Time Complexity : O(n²)
// Space Complexity: O(n)
// ============================================================

String reverseBrute(String s) {
  String result = "";

  for (int i = s.length - 1; i >= 0; i--) {
    result += s[i];
  }

  return result;
}

// ============================================================
// 2. BUILT-IN METHODS
// ============================================================
//
// Pattern:
// Library Functions
//
// Why this approach?
// - Very short and readable.
// - Preferred in production code.
// - Time complexity is O(n).
//
// Why is it not the best interview approach?
// - Relies on Dart library methods.
// - Does not demonstrate algorithmic thinking.
// - Interviewers may ask for manual implementation.
//
// Time Complexity : O(n)
// Space Complexity: O(n)
// ============================================================

String reverseBuiltIn(String s) {
  return s.split("").reversed.join();
}

// ============================================================
// 3. TWO POINTERS (OPTIMAL)
// ============================================================
//
// Pattern:
// Two Pointers
//
// Why this approach?
// - Standard interview solution.
// - Swaps characters from both ends.
// - Demonstrates knowledge of the Two Pointer pattern.
//
// Why is it considered optimal?
// - No repeated string creation.
// - Efficient swapping.
// - Commonly expected in coding interviews.
//
// Note:
// Dart String is immutable, so we first convert it into
// a List<String>. Therefore, extra space is O(n).
// In languages with mutable character arrays,
// this can be done in-place with O(1) space.
//
// Time Complexity : O(n)
// Space Complexity: O(n) (O(1) if mutable character array)
// ============================================================

String reverseTwoPointers(String s) {
  List<String> chars = s.split("");

  int left = 0;
  int right = chars.length - 1;

  while (left < right) {
    String temp = chars[left];
    chars[left] = chars[right];
    chars[right] = temp;

    left++;
    right--;
  }

  return chars.join();
}


// reverse list 
// reverse words
//