// File: reverse_character_array_interview.dart

// ============================================================
// LEETCODE 344. REVERSE STRING
// ============================================================
//
// Problem:
// Reverse all characters in a character array.
//
// Modify the input array in-place with O(1) extra memory.
//
// Example 1:
// Input : ["h","e","l","l","o"]
// Output: ["o","l","l","e","h"]
//
// Example 2:
// Input : ["H","a","n","n","a","h"]
// Output: ["h","a","n","n","a","H"]
//
// ============================================================
// APPROACHES
// ============================================================
//
// 1. Brute Force (Extra Array)
// 2. Better (Built-in Methods)
// 3. Optimal (Two Pointers - In Place)
//
// ============================================================

void main() {
  List<String> input = ["h", "e", "l", "l", "o"];

  print("Input         : $input");

  print("Brute Force   : ${reverseBrute(List.from(input))}");

  print("Built-in      : ${reverseBuiltIn(List.from(input))}");

  List<String> optimal = List.from(input);
  reverseTwoPointers(optimal);
  print("Two Pointers  : $optimal");
}

// ============================================================
// 1. BRUTE FORCE (EXTRA ARRAY)
// ============================================================
//
// Pattern:
// Extra Array
//
// Why this approach?
// - Easy to understand.
// - Creates a new reversed array.
// - Good beginner solution.
//
// Why is it not better?
// - Requires additional memory.
// - Does not satisfy the in-place requirement.
//
// Time Complexity : O(n)
// Space Complexity: O(n)
// ============================================================

List<String> reverseBrute(List<String> s) {
  List<String> result = [];

  for (int i = s.length - 1; i >= 0; i--) {
    result.add(s[i]);
  }

  return result;
}

// ============================================================
// 2. BUILT-IN METHODS
// ============================================================
//
// Pattern:
// Library Functions
//
// Why this approach?
// - Short and readable.
// - Uses Dart's built-in APIs.
//
// Why is it not the best interview approach?
// - Uses extra memory.
// - Does not demonstrate the algorithm.
// - Does not satisfy the in-place requirement.
//
// Time Complexity : O(n)
// Space Complexity: O(n)
// ============================================================

List<String> reverseBuiltIn(List<String> s) {
  return s.reversed.toList();
}

// ============================================================
// 3. TWO POINTERS (OPTIMAL)
// ============================================================
//
// Pattern:
// Two Pointers
//
// Why this approach?
// - Swaps elements from both ends.
// - Reverses the array in-place.
// - Meets the problem constraints.
//
// Why is it considered optimal?
// - No extra array is created.
// - Constant extra space.
// - Standard interview solution.
//
// Time Complexity : O(n)
// Space Complexity: O(1)
// ============================================================

void reverseTwoPointers(List<String> s) {
  int left = 0;
  int right = s.length - 1;

  while (left < right) {
    String temp = s[left];
    s[left] = s[right];
    s[right] = temp;

    left++;
    right--;
  }
}