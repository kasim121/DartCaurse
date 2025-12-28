// File: reverse_string.dart
//
// PROBLEM:
// Given a string, reverse it and return the reversed string.
//
// Example:
// Input:  "hello"
// Output: "olleh"

void main() {
  String input = "hello";

  print("Input String: $input\n");

  print("Brute Force Output: ${reverseBruteForce(input)}");
  print("Optimized (StringBuffer) Output: ${reverseBuffer(input)}");
  print("Optimized (Two-pointer) Output: ${reverseTwoPointer(input)}");
}

// ----------------------------------------------------------------------
// 1️⃣ BRUTE FORCE APPROACH (String concatenation)
// Time Complexity:    O(n²)
// Space Complexity:   O(n)
// ----------------------------------------------------------------------
String reverseBruteForce(String s) {
  String result = "";

  // Behind-the-scenes trace (for "hello"):
  //
  // i = 4 → result = "" + "o" = "o"
  // i = 3 → result = "o" + "l" = "ol"
  // i = 2 → result = "ol" + "l" = "oll"
  // i = 1 → result = "oll" + "e" = "olle"
  // i = 0 → result = "olle" + "h" = "olleh"

  for (int i = s.length - 1; i >= 0; i--) {
    result += s[i]; // costly string concatenation
  }

  return result; // "olleh"
}

// ----------------------------------------------------------------------
// 2️⃣ OPTIMIZED APPROACH (Using StringBuffer)
// Time Complexity:    O(n)
// Space Complexity:   O(n)
// ----------------------------------------------------------------------
String reverseBuffer(String s) {
  StringBuffer sb = StringBuffer();

  // Behind-the-scenes:
  // sb = ""
  // i = 4 → sb = "o"
  // i = 3 → sb = "ol"
  // i = 2 → sb = "oll"
  // i = 1 → sb = "olle"
  // i = 0 → sb = "olleh"

  for (int i = s.length - 1; i >= 0; i--) {
    sb.write(s[i]);
  }

  return sb.toString(); // "olleh"
}

// ----------------------------------------------------------------------
// 3️⃣ OPTIMIZED APPROACH (Two-pointer technique)
// Convert string to list of chars, swap from both ends.
// Time Complexity:    O(n)
// Space Complexity:   O(n) because strings are immutable
// ----------------------------------------------------------------------
String reverseTwoPointer(String s) {
  List<String> chars = s.split("");

  int left = 0;
  int right = chars.length - 1;

  // Behind-the-scenes for "hello":
  //
  // chars = ["h","e","l","l","o"]
  //
  // Step 1: swap(chars[0], chars[4]) → ["o","e","l","l","h"]
  // Step 2: swap(chars[1], chars[3]) → ["o","l","l","e","h"]
  // Stop (left >= right)
  //
  // join → "olleh" 7

  while (left < right) {
    // swap
    String temp = chars[left];
    chars[left] = chars[right];
    chars[right] = temp;

    left++;
    right--;
  }

  return chars.join(""); // "olleh"
}
