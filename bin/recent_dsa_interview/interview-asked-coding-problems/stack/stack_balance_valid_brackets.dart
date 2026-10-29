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
// INPUT:  "({[]})"
// OUTPUT: true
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
// LOGIC:
// 1. Push every opening bracket onto the stack.
// 2. For a closing bracket, return false if the stack is empty.
// 3. Pop the last opening bracket.
// 4. Check whether the brackets match.
// 5. Finally, the stack must be empty.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
// ============================================================

bool isValid(String str) {
  List<String> stack = [];

  for (int i = 0; i < str.length; i++) {
    String current = str[i];

    // Store opening brackets.
    if (current == '(' || current == '{' || current == '[') {
      stack.add(current);
    } else {
      // No opening bracket available to match.
      if (stack.isEmpty) {
        return false;
      }

      String last = stack.removeLast();

      // Check matching bracket types.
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

  // Unmatched opening brackets make the string invalid.
  return stack.isEmpty;
}

// ============================================================
// INTERVIEW NOTES:
//
// BRUTE FORCE (OPTIONAL):
// Repeatedly remove matching adjacent pairs such as (), [],
// and {} until no more pairs can be removed.
// This can take O(n²) time.
//
// BETTER APPROACH:
// No separate, standard intermediate approach is necessary.
//
// OPTIMAL APPROACH:
// Stack — O(n) time and O(n) space.
// ============================================================
```
