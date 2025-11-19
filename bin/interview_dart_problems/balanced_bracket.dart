// File: balanced_bracket.dart
//
// PROBLEM:
// Given a string of brackets (), {}, [] — check if it is BALANCED.
//
// A string is balanced if every opening bracket
// has the correct closing bracket in correct order.
//
// Example:
// Input:  "{[()()]}"
// Output: true
//
// Input:  "{[(])}"
// Output: false
//
// We will solve using:
// 1) BRUTE FORCE   (remove valid pairs repeatedly)  O(n²)
// 2) OPTIMIZED     (stack approach)                O(n)

void main() {
  String s1 = "{[()()]}";
  String s2 = "{[(])}";
  String s3 = "((()))";
  String s4 = "([)]";
  String s5 = "]";
  String s6 = "";

  print("Brute Force: ${isBalancedBruteForce(s1)}");
  print("Brute Force: ${isBalancedBruteForce(s2)}");
  print("Brute Force: ${isBalancedBruteForce(s3)}");
  print("Brute Force: ${isBalancedBruteForce(s4)}");
  print("Brute Force: ${isBalancedBruteForce(s5)}");
  print("Brute Force: ${isBalancedBruteForce(s6)}");

  print("\nOptimized: ${isBalancedOptimized(s1)}");
  print("Optimized: ${isBalancedOptimized(s2)}");
  print("Optimized: ${isBalancedOptimized(s3)}");
  print("Optimized: ${isBalancedOptimized(s4)}");
  print("Optimized: ${isBalancedOptimized(s5)}");
  print("Optimized: ${isBalancedOptimized(s6)}");
}

// ======================================================================
// 1️⃣ BRUTE FORCE APPROACH
// Remove valid pairs "()", "{}", "[]" until string stops changing.
// If final string is empty → balanced
//
// Time Complexity:  O(n²)
// Space Complexity: O(1)
// ======================================================================
bool isBalancedBruteForce(String s) {
  // Behind-the-scenes trace:
  // Example → "{[()]}"
  //
  // Step 1: replace "()" → "{[]}"
  // Step 2: replace "[]" → "{}"
  // Step 3: replace "{}" → ""
  // End → balanced

  String prev;

  do {
    prev = s;
    s = s.replaceAll("()", "");
    s = s.replaceAll("{}", "");
    s = s.replaceAll("[]", "");
  } while (s != prev); // loop until no change

  return s.isEmpty;
}

// ======================================================================
// 2️⃣ OPTIMIZED APPROACH — STACK
//
// Time Complexity:  O(n)
// Space Complexity: O(n)
//
// Behind-the-scenes trace example for "{[()]}"
//
// char '{' → push → stack = ['{']
// char '[' → push → stack = ['{','[']
// char '(' → push → stack = ['{','[','(']
// char ')' → matches '(' → pop → stack = ['{','[']
// char ']' → matches '[' → pop → stack = ['{']
// char '}' → matches '{' → pop → stack = []
// stack empty → balanced
// ======================================================================
bool isBalancedOptimized(String s) {
  List<String> stack = [];

  Map<String, String> pairs = {
    ')': '(',
    ']': '[',
    '}': '{',
  };

  for (int i = 0; i < s.length; i++) {
    String ch = s[i];

    // Opening brackets — push
    if (ch == '(' || ch == '[' || ch == '{') {
      stack.add(ch);

      // TRACE:
      // print("Push $ch → stack: $stack");
    }

    // Closing brackets — must match last pushed
    else if (pairs.containsKey(ch)) {

      // Case 1: stack empty → invalid
      // print("Closing $ch but stack empty → false");
      if (stack.isEmpty) return false;

      // Case 2: top of stack mismatch
      // Example:
      // stack = ['['], ch = ')'
      // pairs[')'] = '(' ≠ '[' → false
      if (stack.last != pairs[ch]) {
        return false;
      }

      // Match → pop
      stack.removeLast();

      // TRACE:
      // print("Matched $ch → pop → stack: $stack");
    }
  }

  // Balanced only if stack empty
  return stack.isEmpty;
}
