// ============================================================
// FILE: string_palindrome.dart
// TOPIC: Strings, Loops, Two Pointers
// PROBLEM: Valid Palindrome
//
// PROBLEM STATEMENT:
// Given a string, check whether it reads the same forward
// and backward.
//
// EXAMPLES:
// Input:  "madam"
// Output: true
//
// Input:  "hello"
// Output: false
//
// Input:  "level"
// Output: true
//
// APPROACHES:
// 1. Using Inbuilt Methods
// 2. Using a Loop
// 3. Using Two Pointers
// ============================================================
void main() {
  String text = "madam";
  print("Input: $text");
  print("Approach 1 - Inbuilt: ${isPalindromeInbuilt(text)}");
  print("Approach 2 - Loop: ${isPalindromeLoop(text)}");
  print("Approach 3 - Two Pointers: ${isPalindromeTwoPointers(text)}");
}
// ============================================================
// APPROACH 1: USING INBUILT METHODS
// ============================================================
//
// LOGIC:
// 1. Split the string into a list of characters.
// 2. Reverse the list using reversed.
// 3. Join the reversed characters into a string.
// 4. Compare the original string with the reversed string.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
//
// ============================================================
bool isPalindromeInbuilt(String text) {
  String reversed = text.split('').reversed.join('');
  return text == reversed;
}
// ============================================================
// APPROACH 2: USING A LOOP
// ============================================================
//
// LOGIC:
// 1. Create an empty string called reversed.
// 2. Start iterating from the last index.
// 3. Append each character to reversed.
// 4. Compare the original string with the reversed string.
//
// TIME COMPLEXITY: O(n²) with repeated string concatenation
// SPACE COMPLEXITY: O(n)
//
// NOTE:
// Dart strings are immutable. Repeated concatenation can
// create new strings, making this approach less efficient.
//
// ============================================================
bool isPalindromeLoop(String text) {
  String reversed = '';
  for (int i = text.length - 1; i >= 0; i--) {
    reversed += text[i];
  }
  return text == reversed;
}
// ============================================================
// APPROACH 3: USING TWO POINTERS
// ============================================================
//
// LOGIC:
// 1. Initialize left at the first index.
// 2. Initialize right at the last index.
// 3. Compare the characters at both pointers.
// 4. If they are different, return false.
// 5. If they match, move left forward and right backward.
// 6. Continue until left is no longer less than right.
// 7. If all characters match, return true.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(1) auxiliary space
//
// ============================================================
bool isPalindromeTwoPointers(String text) {
  int left = 0;
  int right = text.length - 1;
  while (left < right) {
    if (text[left] != text[right]) {
      return false;
    }
    left++;
    right--;
  }
  return true;
}
// ============================================================
// TWO POINTERS: STEP-BY-STEP TRACE
// ============================================================
//
// INPUT: "madam"
//
// Index:     0   1   2   3   4
// String:    m   a   d   a   m
//
// Initial:
// left  = 0
// right = 4
//
// ITERATION 1:
// text[left]  = 'm'
// text[right] = 'm'
// Both characters match.
//
// left++  -> 1
// right-- -> 3
//
// ITERATION 2:
// text[left]  = 'a'
// text[right] = 'a'
// Both characters match.
//
// left++  -> 2
// right-- -> 2
//
// LOOP CONDITION:
// left < right
// 2 < 2 -> false
//
// All characters matched.
//
// OUTPUT: true
//
// ============================================================
// IMPORTANT EXPRESSIONS
// ============================================================
//
// text.split('')
// Converts a string into a list of characters.
//
// .reversed
// Returns the elements in reverse order.
//
// .join('')
// Combines list elements into a string.
//
// text.length - 1
// Gives the last valid index of the string.
//
// left < right
// Ensures the pointers move towards the middle.
//
// left++
// Moves the left pointer forward.
//
// right--
// Moves the right pointer backward.
//
// ============================================================
// EDGE CASES
// ============================================================
//
// Input: ""       Output: true
// Input: "a"      Output: true
// Input: "aa"     Output: true
// Input: "ab"     Output: false
// Input: "madam"  Output: true
// Input: "hello"  Output: false
//
// NOTE:
// These implementations perform exact, case-sensitive
// comparisons. For example, "Madam" returns false.
//
// Dart String indexing and split('') operate on UTF-16
// code units. For full Unicode grapheme support, use the
// characters package.
//
// ============================================================
// KEY INTERVIEW TAKEAWAYS
// ============================================================
//
// 1. Inbuilt approach is simple and readable.
// 2. Loop approach helps understand string traversal.
// 3. Two Pointers is the most space-efficient approach here.
// 4. Two Pointers avoids creating a reversed copy.
// 5. For large strings, prefer the Two Pointers approach
//    when exact character comparison is sufficient.
//
// ============================================================