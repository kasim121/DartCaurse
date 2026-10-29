```dart
// ============================================================
// PROBLEM: Insert Asterisk at Even Indices
// TOPIC: String, String Manipulation
// DIFFICULTY: Easy
// PLATFORM: General DSA Practice
//
// PROBLEM STATEMENT:
// Given a string, insert '*' before every character
// whose index is even (0-based indexing).
//
// INPUT:
// "abcde"
//
// OUTPUT:
// "*a*b*c*d*e"
//
// EXPLANATION:
// Index 0 -> a -> *a
// Index 1 -> b -> b
// Index 2 -> c -> *c
// Index 3 -> d -> d
// Index 4 -> e -> *e
//
// APPROACH: Loop + String
// ============================================================

void main() {
  String str = "abcde";

  String result = addAsteriskAtEvenPosition(str);

  print(result); // Output: *a*bc*de
}

// ============================================================
// FUNCTION: Add Asterisk at Even Positions
//
// LOGIC:
// 1. Iterate through each character.
// 2. If the index is even, add '*'.
// 3. Add the current character.
//
// TIME COMPLEXITY: O(n²) due to repeated string concatenation
// SPACE COMPLEXITY: O(n²) in implementations with immutable
// strings and repeated concatenation.
// ============================================================

String addAsteriskAtEvenPosition(String str) {
  String result = '';

  for (int i = 0; i < str.length; i++) {
    if (i % 2 == 0) {
      result += '*';
    }

    result += str[i];
  }

  return result;
}
```
