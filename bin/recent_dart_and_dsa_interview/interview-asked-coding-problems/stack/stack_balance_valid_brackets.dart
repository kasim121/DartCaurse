// ============================================================
// PROBLEM: Valid Parentheses
// TOPIC: String, Stack, Map
// DIFFICULTY: Easy
// PLATFORM: LeetCode
// PROBLEM NUMBER: 20
//
// PROBLEM STATEMENT:
// Given a string containing '(', ')', '{', '}', '[' and ']',
// determine whether the brackets are balanced.
//
// A string is valid when:
// 1. Every opening bracket has a matching closing bracket.
// 2. Brackets close in the correct order.
// 3. Every closing bracket matches the most recent
//    unmatched opening bracket.
//
// INPUT:  "({[]})"
// OUTPUT: true
//
// APPROACHES:
// 1. Stack with conditional checks
// 2. Stack with Map (Optimal)
// ============================================================

void main() {
  // Approach 1: Conditional checks
  print(isValid("(")); // false

  // Approach 2: Map-based solution
  print(isValidUsingMap("({[]})")); // true

  // print(isValidUsingMap("([)]"));   // false
  // print(isValidUsingMap("((("));    // false
  // print(isValidUsingMap("()[]{}")); // true
  // print(isValidUsingMap("]"));      // false
}

// ============================================================
// WHAT IS A STACK?
//
// A Stack follows LIFO:
// Last In, First Out.
//
// stack.add('(');       // Push
// stack.add('{');       // Push
// stack.removeLast();   // Pop '{' first
//
// WHY USE A STACK?
// The most recently opened bracket must be closed first.
// ============================================================


// ============================================================
// APPROACH 1: STACK WITH CONDITIONAL CHECKS
//
// LOGIC:
// 1. Visit each character.
// 2. Push opening brackets onto the stack.
// 3. For a closing bracket:
//    a. Check whether the stack is empty.
//    b. Pop the most recent opening bracket.
//    c. Check whether the brackets match.
// 4. Finally, check whether the stack is empty.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
// ============================================================

bool isValid(String str) {
  List<String> stack = [];

  for (int i = 0; i < str.length; i++) {
    String current = str[i];

    // STEP 1: Store opening brackets.
    if (current == '(' || current == '{' || current == '[') {
      stack.add(current);
    } else {
      // STEP 2: A closing bracket needs an opening bracket.
      if (stack.isEmpty) {
        return false;
      }

      // STEP 3: Get the most recent opening bracket.
      String last = stack.removeLast();

      // STEP 4: Check whether the brackets match.
      if (last == '(' && current != ')') {
        return false;
      }

      if (last == '{' && current != '}') {
        return false;
      }

      if (last == '[' && current != ']') {
        return false;
      }
    }
  }

  // STEP 5: Check for unmatched opening brackets.
  return stack.isEmpty;
}


// ============================================================
// APPROACH 2: STACK WITH MAP
//
// MAP:
// Closing bracket -> Expected opening bracket
//
// ')': '('
// '}': '{'
// ']': '['
//
// LOGIC:
// 1. Visit each character.
// 2. If it is an opening bracket, push it onto the stack.
// 3. Otherwise:
//    a. If stack is empty, return false.
//    b. Pop the most recent opening bracket.
//    c. Compare it with the expected opening bracket
//       stored in the Map.
// 4. Finally, check whether the stack is empty.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
// ============================================================

bool isValidUsingMap(String str) {
  List<String> stack = [];

  // Map stores closing brackets as keys
  // and their expected opening brackets as values.
  Map<String, String> pairs = {
    ')': '(',
    '}': '{',
    ']': '[',
  };

  for (int i = 0; i < str.length; i++) {
    String current = str[i];

    // STEP 1: Push opening brackets.
    if (current == '(' || current == '{' || current == '[') {
      stack.add(current);
    } else {
      // STEP 2: No opening bracket available.
      if (stack.isEmpty) {
        return false;
      }

      // STEP 3: Remove the most recent opening bracket.
      String last = stack.removeLast();

      // STEP 4: Compare with the expected opening bracket.
      if (last != pairs[current]) {
        return false;
      }
    }
  }

  // STEP 5: Any remaining opening bracket is unmatched.
  return stack.isEmpty;
}


// ============================================================
// DRY RUN: MAP APPROACH
//
// INPUT: "({[]})"
//
// Character    Action                  Stack
// ------------------------------------------------------------
// '('          Push '('                (
// '{'          Push '{'                ( {
// '['          Push '['                ( { [
// ']'          Pop '['; matches         ( {
// '}'          Pop '{'; matches         (
// ')'          Pop '('; matches         Empty
//
// Stack is empty, so the result is true.
//
// ------------------------------------------------------------
//
// INPUT: "([)]"
//
// Character    Action                  Stack
// ------------------------------------------------------------
// '('          Push '('                (
// '['          Push '['                ( [
// ')'          Pop '['                 Mismatch!
//
// pairs[')'] = '('
// last = '['
//
// '[' != '('
// Therefore, return false.
//
// ============================================================
// EDGE CASES:
//
// ""       -> true
// "()"     -> true
// "([)]"   -> false
// "((("    -> false
// ")))"    -> false
//
// ============================================================
// INTERVIEW NOTES:
//
// APPROACH 1:
// Stack + conditional checks.
//
// APPROACH 2:
// Stack + Map.
//
// Both approaches have:
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
//
// WHY USE MAP?
// Instead of writing three separate matching conditions,
// we store the expected opening bracket in a Map.
//
// KEY CONCEPT:
// The last opening bracket must match the next closing bracket.
//
// ============================================================