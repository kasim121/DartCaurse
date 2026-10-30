
// ============================================================
// PROBLEM: Insert * at Even and Odd Indices
// TOPIC: String, Loops, Modulo Operator
// DIFFICULTY: Easy
//
// PROBLEM STATEMENT:
// Given a string, insert '*' before every character
// at an even index or an odd index.
//
// INPUT:
// "abcabcabc"
//
// EVEN INDEX OUTPUT:
// "*ab*ca*bc*ab*c"
//
// ODD INDEX OUTPUT:
// "a*bc*ab*ca*bc"
//
// APPROACH: Loop + if condition + modulo operator
// ============================================================

void main() {
  String str = "abcabcabc";

  String evenResult = insertAtEvenPosition(str);
  String oddResult = insertAtOddPosition(str);

  print("Even Position: $evenResult");
  print("Odd Position: $oddResult");
}

// ============================================================
// METHOD 1: Insert * at Even Indices
//
// EVEN INDICES: 0, 2, 4, 6, 8...
//
// LOGIC:
// 1. Create an empty string.
// 2. Iterate through each character using its index.
// 3. If the index is even, append '*'.
// 4. Append the current character.
// 5. Return the final string.
// ============================================================

String insertAtEvenPosition(String str) {
  StringBuffer s = StringBuffer();

  for (int i = 0; i < str.length; i++) {
    if (i % 2 == 0) {
      s.write("*");
    }

    s.write(str[i]);
  }

  return s.toString();
}

// ============================================================
// METHOD 2: Insert * at Odd Indices
//
// ODD INDICES: 1, 3, 5, 7...
//
// LOGIC:
// 1. Create an empty string.
// 2. Iterate through each character using its index.
// 3. If the index is odd, append '*'.
// 4. Append the current character.
// 5. Return the final string.
// ============================================================

String insertAtOddPosition(String str) {
  StringBuffer s = StringBuffer();

  for (int i = 0; i < str.length; i++) {
    if (i % 2 != 0) {
      s.write("*");
    }

    s.write(str[i]);
  }

  return s.toString();
}

// ============================================================
// DRY RUN: EVEN INDICES
//
// INPUT: "abc"
//
// i = 0, char = 'a'
// 0 % 2 == 0 -> true
// Append '*' and 'a' -> "*a"
//
// i = 1, char = 'b'
// 1 % 2 == 0 -> false
// Append 'b' -> "*ab"
//
// i = 2, char = 'c'
// 2 % 2 == 0 -> true
// Append '*' and 'c' -> "*ab*c"
//
// OUTPUT: "*ab*c"
// ============================================================

// ============================================================
// DRY RUN: ODD INDICES
//
// INPUT: "abc"
//
// i = 0, char = 'a'
// 0 % 2 != 0 -> false
// Append 'a' -> "a"
//
// i = 1, char = 'b'
// 1 % 2 != 0 -> true
// Append '*' and 'b' -> "a*b"
//
// i = 2, char = 'c'
// 2 % 2 != 0 -> false
// Append 'c' -> "a*bc"
//
// OUTPUT: "a*bc"
// ============================================================

// ============================================================
// IMPORTANT CONCEPTS:
//
// 1. String indexing starts at 0.
// 2. i % 2 == 0 identifies even indices.
// 3. i % 2 != 0 identifies odd indices.
// 4. The modulo operator (%) returns the remainder.
// 5. StringBuffer efficiently builds strings.
// 6. The '*' is inserted BEFORE the matching character.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
//
// n = number of characters in the input string
// ============================================================
