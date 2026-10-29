```dart
// ============================================================
// PROBLEM: Valid Parentheses
// TOPIC: String, Stack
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
// INPUT:  "([)]"
// OUTPUT: false
//
// APPROACH: Stack (Optimal)
// ============================================================

void main() {
  print(isValid("({[]})")); // true
  print(isValid("([)]"));   // false
  print(isValid("((("));    // false
  print(isValid("()[]{}")); // true
  print(isValid("]"));      // false
}

// ============================================================
// WHAT IS A STACK?
//
// A Stack follows LIFO:
// Last In, First Out.
//
// Example:
// stack.add('(');  // Push: add an element
// stack.add('{');  // Push: add another element
// stack.removeLast(); // Pop: removes '{' first
//
// WHY USE A STACK?
// The most recently opened bracket must be closed first.
// ============================================================

// ============================================================
// FUNCTION: Check Valid Parentheses
//
// LOGIC:
// 1. Visit each character in the string.
// 2. If it is an opening bracket, push it onto the stack.
// 3. If it is a closing bracket:
//    a. If the stack is empty, return false.
//    b. Otherwise, pop the last opening bracket.
//    c. Check whether the two brackets match.
// 4. After the loop, return true only if the stack is empty.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
// n = number of characters in the string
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

      // STEP 4: Check whether the bracket types match.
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

  // STEP 5: Any remaining opening brackets are unmatched.
  return stack.isEmpty;
}

// ============================================================
// DRY RUN:
//
// INPUT: "({[]})"
//
// Character    Action                 Stack
// ------------------------------------------------------------
// '('          Push '('               (
// '{'          Push '{'               ( {
// '['          Push '['               ( { [
// ']'          Pop '['; matches        ( {
// '}'          Pop '{'; matches        (
// ')'          Pop '('; matches        Empty
//
// Stack is empty, so the result is true.
//
// ------------------------------------------------------------
//
// INPUT: "([)]"
//
// Character    Action                 Stack
// ------------------------------------------------------------
// '('          Push '('               (
// '['          Push '['               ( [
// ')'          Pop '['                Mismatch!
//
// '[' expects ']', not ')', so the result is false.
//
// ============================================================
// EDGE CASES:
//
// ""       -> true  (no unmatched brackets)
// "()"     -> true
// "([)]"   -> false (wrong order)
// "((("    -> false (unclosed brackets)
// ")))"    -> false (no opening bracket)
//
// ============================================================
// INTERVIEW NOTES:
//
// OPTIMAL APPROACH:
// Stack — O(n) time and O(n) space.
//
// KEY CONCEPT:
// The last opening bracket must match the next closing bracket.
//
// BRUTE FORCE (OPTIONAL):
// Repeatedly remove matching adjacent pairs.
// This can take O(n²) time with immutable String operations.
//
// A separate better approach is not necessary for this problem.
// ============================================================
```
