// File: balanced_bracket_interview.dart

// PATTERN:
// 1. Brute Force (String Replacement / Simulation)
// 2. Stack (LIFO) ⭐

// PROBLEM:
// Given a string of brackets (), {}, []
// check if it is balanced.
//
// Example:
// "{[()]}" → true
// "{[(])}" → false

void main() {
  List<String> tests = [
    "{[()()]}",
    "{[(])}",
    "((()))",
    "([)]",
    "]",
    "",
  ];

  for (var s in tests) {
    print("Input: $s");
    print("Brute Force → ${isBalancedBruteForce(s)}");
    print("Optimized   → ${isBalancedStack(s)}");
    print("-------------------------------");
  }
}

// ============================================================
// 🎯 INTERVIEW FLOW (WHAT TO SAY)
// ============================================================

// 1️⃣ Understanding:
// "We need to check if brackets are properly matched and ordered."

// 2️⃣ Brute Force:
// "Repeatedly remove valid pairs → O(n²)"

// 3️⃣ Optimal ⭐:
// "Use stack to track opening brackets → O(n) time"


// ============================================================
// 1️⃣ BRUTE FORCE
// Pattern: Simulation / String Manipulation
// Time: O(n²)
// ============================================================

bool isBalancedBruteForce(String s) {
  String prev;

  do {
    prev = s;
    s = s.replaceAll("()", "");
    s = s.replaceAll("{}", "");
    s = s.replaceAll("[]", "");
  } while (s != prev);

  return s.isEmpty;
}


// ============================================================
// 2️⃣ OPTIMAL ⭐
// Pattern: Stack (LIFO)
// Time: O(n)
// Space: O(n)
// ============================================================

bool isBalancedStack(String s) {
  List<String> stack = [];

  Map<String, String> pairs = {
    ')': '(',
    ']': '[',
    '}': '{',
  };

  for (int i = 0; i < s.length; i++) {
    String ch = s[i];

    // opening bracket → push
    if (ch == '(' || ch == '[' || ch == '{') {
      stack.add(ch);
    }

    // closing bracket → check + pop
    else if (pairs.containsKey(ch)) {
      if (stack.isEmpty || stack.last != pairs[ch]) {
        return false;
      }
      stack.removeLast();
    }
  }

  return stack.isEmpty;
}