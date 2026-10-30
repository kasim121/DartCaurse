```dart
// ============================================================
// FILE: reverse_string.dart
// TOPIC: Strings, Loops, Two Pointers
// PROBLEM: Reverse a String
// ============================================================
//
// PROBLEM STATEMENT:
// Given a string, reverse its characters.
//
// Example:
// Input:  "hello"
// Output: "olleh"
//
// Input:  "dart"
// Output: "trad"
//
// Input:  "a"
// Output: "a"
//
// Input:  ""
// Output: ""
//
// ============================================================
// APPROACH 1: USING A LOOP
// ============================================================
//
// LOGIC:
// 1. Create an empty string called reversed.
// 2. Start from the last character.
// 3. Add each character to reversed.
// 4. Continue until the first character.
//
// TIME COMPLEXITY: O(n²) in typical Dart implementations,
// because repeatedly concatenating strings can copy characters.
//
// SPACE COMPLEXITY: O(n)
//
// ============================================================

String reverseStringLoop(String input) {
  String reversed = '';

  // Start at the last index and move backward.
  for (int i = input.length - 1; i >= 0; i--) {
    reversed += input[i];
  }

  return reversed;
}

// ============================================================
// APPROACH 2: USING A LIST
// ============================================================
//
// LOGIC:
// 1. Convert the string into a list of characters.
// 2. Reverse the list.
// 3. Join the characters into a string.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
//
// NOTE:
// This approach is simple and readable.
//
// ============================================================

String reverseStringList(String input) {
  List<String> characters = input.split('');

  characters = characters.reversed.toList();

  return characters.join();
}

// ============================================================
// APPROACH 3: TWO POINTERS
// ============================================================
//
// LOGIC:
// 1. Convert the string into a list.
// 2. Place one pointer at the beginning.
// 3. Place another pointer at the end.
// 4. Swap the characters at both pointers.
// 5. Move the pointers toward each other.
// 6. Join the list into a string.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
//
// WHY TWO POINTERS?
// One pointer moves forward, while the other moves backward.
//
// ============================================================

String reverseStringTwoPointers(String input) {
  List<String> characters = input.split('');

  int left = 0;
  int right = characters.length - 1;

  while (left < right) {
    // Store the left character temporarily.
    String temp = characters[left];

    // Move the right character to the left position.
    characters[left] = characters[right];

    // Move the original left character to the right position.
    characters[right] = temp;

    // Move pointers toward the center.
    left++;
    right--;
  }

  return characters.join();
}

// ============================================================
// MAIN FUNCTION
// ============================================================

void main() {
  String input = "hello";

  print("Original string: $input");

  print("Loop approach: ${reverseStringLoop(input)}");

  print("List approach: ${reverseStringList(input)}");

  print("Two-pointer approach: ${reverseStringTwoPointers(input)}");
}

// ============================================================
// COMPLETE TRACE: TWO-POINTER APPROACH
// ============================================================
//
// Input:
// "hello"
//
// Convert to list:
// ['h', 'e', 'l', 'l', 'o']
//
// INITIALIZATION:
// left = 0
// right = 4
//
// ------------------------------------------------------------
// ITERATION 1:
//
// Condition:
// left < right
// 0 < 4 → true
//
// characters[left]  = 'h'
// characters[right] = 'o'
//
// Swap:
// temp = 'h'
// characters[0] = 'o'
// characters[4] = 'h'
//
// List after swapping:
// ['o', 'e', 'l', 'l', 'h']
//
// Move pointers:
// left = 1
// right = 3
//
// ------------------------------------------------------------
// ITERATION 2:
//
// Condition:
// 1 < 3 → true
//
// characters[left]  = 'e'
// characters[right] = 'l'
//
// Swap:
// temp = 'e'
// characters[1] = 'l'
// characters[3] = 'e'
//
// List after swapping:
// ['o', 'l', 'l', 'e', 'h']
//
// Move pointers:
// left = 2
// right = 2
//
// ------------------------------------------------------------
// ITERATION 3:
//
// Condition:
// 2 < 2 → false
//
// Loop ends.
//
// Final list:
// ['o', 'l', 'l', 'e', 'h']
//
// Join the characters:
// "olleh"
//
// FINAL OUTPUT:
// olleh
//
// ============================================================
// UNDERSTANDING IMPORTANT EXPRESSIONS
// ============================================================
//
// 1. input.length - 1
//
// Strings use zero-based indexing.
//
// For "hello":
// h -> index 0
// e -> index 1
// l -> index 2
// l -> index 3
// o -> index 4
//
// Length = 5
// Last index = 5 - 1 = 4
//
// ------------------------------------------------------------
//
// 2. characters.reversed
//
// Returns the elements in reverse order as an iterable.
//
// .toList() converts that iterable into a list.
//
// ------------------------------------------------------------
//
// 3. characters.join()
//
// Combines all list elements into one string.
//
// Example:
// ['o', 'l', 'l', 'e', 'h'].join()
//
// Result:
// "olleh"
//
// ------------------------------------------------------------
//
// 4. while (left < right)
//
// Continues swapping while the left pointer is before the
// right pointer.
//
// When the pointers meet or cross, the reversal is complete.
//
// ============================================================
// EDGE CASES
// ============================================================
//
// Input: "hello" -> "olleh"
// Input: "dart"  -> "trad"
// Input: "a"     -> "a"
// Input: ""      -> ""
// Input: "aa"    -> "aa"
// Input: "ab"    -> "ba"
//
// ============================================================
// IMPORTANT NOTE ABOUT UNICODE
// ============================================================
//
// Dart's String indexing and split('') operate on UTF-16 code
// units, not necessarily complete user-perceived characters.
//
// For strings containing some emoji or combined characters,
// these simple approaches may not reverse visible characters
// correctly. Use the characters package and its grapheme
// cluster support when that is required.
//
// ============================================================
// KEY POINTS TO REMEMBER
// ============================================================
//
// 1. A string is immutable in Dart.
// 2. Convert to a list when you need to swap characters.
// 3. Two pointers start at opposite ends.
// 4. Swap, then move left++ and right--.
// 5. Stop when left >= right.
// 6. Two-pointer reversal takes O(n) time and O(n) space.
// 7. The list approach is the simplest readable solution.
//
// ============================================================
```
