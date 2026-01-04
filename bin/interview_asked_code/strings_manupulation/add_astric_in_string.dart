// File: add_astric_in_string.dart
//
// PROBLEM:
// Given a string, insert an asterisk (*) between every character.
//
// Example:
// Input:  "hello"
// Output: "h*e*l*l*o"

void main() {
  String input = "hello";

  print("Input String: $input\n");

  print("Brute Force Output: ${addAsteriskBruteForce(input)}");
  print("Optimized (split + join) Output: ${addAsteriskOptimized(input)}");
  print("Optimized (StringBuffer) Output: ${addAsteriskBuffer(input)}");
}

// ----------------------------------------------------------------------
// 1️⃣ BRUTE FORCE APPROACH (with FULL substitution tracing)
// ----------------------------------------------------------------------
String addAsteriskBruteForce(String s) {
  String result = "";
  // Initially:
  // result = ""

  for (int i = 0; i < s.length; i++) {

    // ----------- ITERATION TRACE ----------- //

    // If input = "hello":

    // 🔹 i = 0
    // result = "" + "h" = "h"
    // Condition check → (0 != 4) → TRUE
    // Add "*" → result = "h*"

    // 🔹 i = 1
    // result = "h*" + "e" = "h*e"
    // Condition → (1 != 4) → TRUE
    // Add "*" → result = "h*e*"

    // 🔹 i = 2
    // result = "h*e*" + "l" = "h*e*l"
    // Condition → (2 != 4) → TRUE
    // Add "*" → result = "h*e*l*"

    // 🔹 i = 3
    // result = "h*e*l*" + "l" = "h*e*l*l"
    // Condition → (3 != 4) → TRUE
    // Add "*" → result = "h*e*l*l*"

    // 🔹 i = 4
    // result = "h*e*l*l*" + "o" = "h*e*l*l*o"
    // Condition → (4 != 4) → FALSE
    // Do NOT add "*"
    // Final → "h*e*l*l*o"

    result += s[i];

    // THIS WAS MISSING — FULL SUBSTITUTION ADDED BELOW
    if (i != s.length - 1) {
      // When TRUE (i = 0,1,2,3):
      // result = result + "*"
      result += "*";
    } else {
      // When FALSE (i = last index):
      // NO CHANGE
      // result remains unchanged
    }
  }

  return result;  // "h*e*l*l*o"
}

// ----------------------------------------------------------------------
// 2️⃣ OPTIMIZED APPROACH (split + join)
// ----------------------------------------------------------------------
String addAsteriskOptimized(String s) {
  // "hello".split("") → ["h","e","l","l","o"]
  // join("*") →
  // "h" + "*" + "e" + "*" + "l" + "*" + "l" + "*" + "o"
  return s.split("").join("*");
}

// ----------------------------------------------------------------------
// 3️⃣ OPTIMIZED APPROACH (StringBuffer)
// FULL substitution logic
// ----------------------------------------------------------------------
String addAsteriskBuffer(String s) {
  StringBuffer sb = StringBuffer();

  for (int i = 0; i < s.length; i++) {

    // Same exact tracing as above:
    // sb = sb + s[i]
    // If i != last → sb = sb + "*"

    // Example for "hello":

    // i = 0 → sb = "h" → condition TRUE → sb = "h*"
    // i = 1 → sb = "h*e" → TRUE → sb = "h*e*"
    // i = 2 → sb = "h*e*l" → TRUE → sb = "h*e*l*"
    // i = 3 → sb = "h*e*l*l" → TRUE → sb = "h*e*l*l*"
    // i = 4 → sb = "h*e*l*l*o" → FALSE → NO "*"

    sb.write(s[i]);

    if (i != s.length - 1) {
      // TRUE → add "*"
      sb.write("*");
    } else {
      // FALSE → do nothing
    }
  }

  return sb.toString();  // "h*e*l*l*o"
}
