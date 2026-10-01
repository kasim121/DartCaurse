void main() {
  // ================================
  // TEST CASES (EDGE + NORMAL)
  // ================================

  List<String> testCases = [
    "",           // empty → true
    "()",         // simple valid
    "()[]{}",     // multiple valid
    "({[]})",     // nested valid
    "(]",         // mismatch
    "([)]",       // wrong order
    "(((",        // only opening
    ")))",        // only closing
    "]",          // starts with closing
    "()}",        // extra closing at end
    "{[()]}",     // complex valid
  ];

  for (String input in testCases) {
    print("Input: $input");

    print("Brute: ${isBalancedBrute(input)}");
    print("Stack(Map): ${isBalancedStack(input)}");
    print("Stack(No Map): ${isBalancedOptimal(input)}");

    print("---------------------------");
  }
}

//////////////////////////////////////////////////////////////
// 1️⃣ BRUTE FORCE
// Time: O(n²)
// Space: O(1) (ignoring string recreation)
//////////////////////////////////////////////////////////////

bool isBalancedBrute(String s) {
  bool changed = true;

  while (changed) {
    changed = false;

    if (s.contains("()")) {
      s = s.replaceAll("()", "");
      changed = true;
    }
    if (s.contains("[]")) {
      s = s.replaceAll("[]", "");
      changed = true;
    }
    if (s.contains("{}")) {
      s = s.replaceAll("{}", "");
      changed = true;
    }
  }

  return s.isEmpty;
}

//////////////////////////////////////////////////////////////
// 2️⃣ STACK + MAP (STANDARD)
// Time: O(n)
// Space: O(n)
//////////////////////////////////////////////////////////////

bool isBalancedStack(String s) {
  List<String> stack = [];

  Map<String, String> pairs = {
    ')': '(',
    ']': '[',
    '}': '{',
  };

  for (int i = 0; i < s.length; i++) {
    String ch = s[i];

    // Opening
    if (ch == '(' || ch == '[' || ch == '{') {
      stack.add(ch);
    }

    // Closing
    else if (pairs.containsKey(ch)) {
      if (stack.isEmpty || stack.last != pairs[ch]) {
        return false;
      }
      stack.removeLast();
    }
  }

  return stack.isEmpty;
}

//////////////////////////////////////////////////////////////
// 3️⃣ STACK (NO MAP) → CLEAN / INTERVIEW FRIENDLY
// Time: O(n)
// Space: O(n)
//////////////////////////////////////////////////////////////

bool isBalancedOptimal(String s) {
  List<String> stack = [];

  for (int i = 0; i < s.length; i++) {
    String ch = s[i];

    if (ch == '(' || ch == '[' || ch == '{') {
      stack.add(ch);
    } else {
      if (stack.isEmpty) return false;

      String top = stack.removeLast();

      if ((ch == ')' && top != '(') ||
          (ch == ']' && top != '[') ||
          (ch == '}' && top != '{')) {
        return false;
      }
    }
  }

  return stack.isEmpty;
}
