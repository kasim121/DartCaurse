// File: add_asterisk_between_chars_interview.dart

// PATTERN:
// 1. Brute Force (String Concatenation)
// 2. String Traversal + StringBuffer ⭐ (Optimal)
// 3. Built-in Traversal (split + join)

// PROBLEM:
// Insert '*' between every character in a string.
//
// Example:
// Input:  "hello"
// Output: "h*e*l*l*o"

void main() {
  String input = "hello";

  print("Input                : $input");
  print("Brute Force          : ${addAsteriskBruteForce(input)}");
  print("Split + Join         : ${addAsteriskSplitJoin(input)}");
  print("StringBuffer (Best)  : ${addAsteriskBuffer(input)}");
}

// ============================================================
// 🎯 INTERVIEW FLOW (WHAT TO SAY)
// ============================================================

// 1️⃣ Understanding:
// "We need to insert '*' between every character."

// 2️⃣ Brute Force:
// "Use string concatenation → O(n²)"

// 3️⃣ Optimal ⭐:
// "Use StringBuffer to build result efficiently → O(n)"

// 4️⃣ Alternative:
// "Use split + join for concise solution"


// ============================================================
// 1️⃣ BRUTE FORCE
// Pattern: String Concatenation
// Time: O(n²)
// ============================================================

String addAsteriskBruteForce(String s) {
  String result = "";

  for (int i = 0; i < s.length; i++) {
    result += s[i];

    if (i != s.length - 1) {
      result += "*";
    }
  }

  return result;
}


// ============================================================
// 2️⃣ BUILT-IN (split + join)
// Pattern: Traversal (Library-based)
// Time: O(n)
// ============================================================

String addAsteriskSplitJoin(String s) {
  return s.split("").join("*");
}


// ============================================================
// 3️⃣ OPTIMAL ⭐
// Pattern: String Traversal (Simulation)
// Time: O(n)
// ============================================================

String addAsteriskBuffer(String s) {
  StringBuffer sb = StringBuffer();

  for (int i = 0; i < s.length; i++) {
    sb.write(s[i]);

    if (i != s.length - 1) {
      sb.write("*");
    }
  }

  return sb.toString();
}