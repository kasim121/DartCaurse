```dart
// ============================================================
// FILE: count_char_or_string_freq.dart
// TOPIC: Strings, HashMap, Map, Frequency Counting
// PROBLEM: Count Character and String Frequencies
// ============================================================
//
// PROBLEM 1:
// Count how many times each character appears in a string.
//
// Input:  "banana"
// Output: {b: 1, a: 3, n: 2}
//
// PROBLEM 2:
// Count how many times each word appears in a sentence.
//
// Input:  "dart is fun and dart is powerful"
// Output: {dart: 2, is: 2, fun: 1, and: 1, powerful: 1}
//
// IMPORTANT:
// Character frequency counts individual characters.
// Word frequency counts complete words.
//
// ============================================================
// APPROACH 1: CHARACTER FREQUENCY USING MAP
// ============================================================
//
// WHAT IS A MAP?
// A Map stores key-value pairs.
//
// Example:
// {
//   'b': 1,
//   'a': 3,
//   'n': 2
// }
//
// Key   = character
// Value = frequency
//
// LOGIC:
// 1. Start with an empty Map.
// 2. Visit each character.
// 3. If the character exists, increment its count.
// 4. Otherwise, initialize its count to 1.
//
// TIME COMPLEXITY: O(n) average
// SPACE COMPLEXITY: O(k)
//
// n = number of characters in the string.
// k = number of distinct characters.
//
// ============================================================

Map<String, int> countCharacterFrequency(String input) {
  Map<String, int> frequency = {};

  for (int i = 0; i < input.length; i++) {
    String character = input[i];

    // If the character exists, increase its count.
    // Otherwise, start its count at 1.
    frequency[character] = (frequency[character] ?? 0) + 1;
  }

  return frequency;
}

// ============================================================
// APPROACH 2: WORD FREQUENCY USING MAP
// ============================================================
//
// LOGIC:
// 1. Convert the sentence to lowercase.
// 2. Split it into words.
// 3. Count each word using a Map.
//
// NOTE:
// This simple approach splits on whitespace.
// Punctuation remains attached to words, so "dart" and
// "dart," are treated as different words.
//
// ============================================================

Map<String, int> countWordFrequency(String sentence) {
  Map<String, int> frequency = {};

  // Normalize case so "Dart" and "dart" count as the same word.
  List<String> words = sentence.toLowerCase().split(
        RegExp(r'\s+'),
      );

  for (String word in words) {
    if (word.isEmpty) continue;

    frequency[word] = (frequency[word] ?? 0) + 1;
  }

  return frequency;
}

// ============================================================
// APPROACH 3: COUNT A SPECIFIC CHARACTER
// ============================================================
//
// Example:
// Input: "banana", target = "a"
// Output: 3
//
// This approach counts only the character provided.
//
// ============================================================

int countSpecificCharacter(String input, String target) {
  if (target.length != 1) {
    throw ArgumentError('Target must be exactly one character.');
  }

  int count = 0;

  for (int i = 0; i < input.length; i++) {
    if (input[i] == target) {
      count++;
    }
  }

  return count;
}

// ============================================================
// MAIN FUNCTION
// ============================================================

void main() {
  // ----------------------------------------------------------
  // TEST 1: CHARACTER FREQUENCY
  // ----------------------------------------------------------

  String text = "banana";

  print("Input string: $text");
  print("Character frequency: ${countCharacterFrequency(text)}");

  // Expected:
  // {b: 1, a: 3, n: 2}

  // ----------------------------------------------------------
  // TEST 2: WORD FREQUENCY
  // ----------------------------------------------------------

  String sentence = "dart is fun and dart is powerful";

  print("\nInput sentence: $sentence");
  print("Word frequency: ${countWordFrequency(sentence)}");

  // Expected:
  // {dart: 2, is: 2, fun: 1, and: 1, powerful: 1}

  // ----------------------------------------------------------
  // TEST 3: SPECIFIC CHARACTER
  // ----------------------------------------------------------

  print("\nCount of 'a': ${countSpecificCharacter("banana", "a")}");

  // Expected:
  // 3
}

// ============================================================
// COMPLETE TRACE: CHARACTER FREQUENCY OF "banana"
// ============================================================
//
// INITIALIZATION:
//
// input = "banana"
// frequency = {}
//
// ------------------------------------------------------------
// ITERATION 1:
// i = 0
// character = input[0] = 'b'
//
// frequency['b'] ?? 0 = 0
// frequency['b'] = 0 + 1 = 1
//
// Map:
// {b: 1}
//
// ------------------------------------------------------------
// ITERATION 2:
// i = 1
// character = input[1] = 'a'
//
// frequency['a'] ?? 0 = 0
// frequency['a'] = 0 + 1 = 1
//
// Map:
// {b: 1, a: 1}
//
// ------------------------------------------------------------
// ITERATION 3:
// i = 2
// character = input[2] = 'n'
//
// frequency['n'] ?? 0 = 0
// frequency['n'] = 0 + 1 = 1
//
// Map:
// {b: 1, a: 1, n: 1}
//
// ------------------------------------------------------------
// ITERATION 4:
// i = 3
// character = input[3] = 'a'
//
// frequency['a'] = 1
// frequency['a'] = 1 + 1 = 2
//
// Map:
// {b: 1, a: 2, n: 1}
//
// ------------------------------------------------------------
// ITERATION 5:
// i = 4
// character = input[4] = 'n'
//
// frequency['n'] = 1
// frequency['n'] = 1 + 1 = 2
//
// Map:
// {b: 1, a: 2, n: 2}
//
// ------------------------------------------------------------
// ITERATION 6:
// i = 5
// character = input[5] = 'a'
//
// frequency['a'] = 2
// frequency['a'] = 2 + 1 = 3
//
// Final Map:
// {b: 1, a: 3, n: 2}
//
// ============================================================
// UNDERSTANDING THIS EXPRESSION
// ============================================================
//
// frequency[character] = (frequency[character] ?? 0) + 1;
//
// BREAKDOWN:
//
// frequency[character]:
// Gets the current count for this character.
//
// ?? 0:
// If the character does not exist in the Map, use 0.
//
// + 1:
// Increase the count by one.
//
// Example 1: First occurrence of 'a'
//
// frequency['a'] = null
//
// (null ?? 0) + 1
// 0 + 1 = 1
//
// Result:
// frequency['a'] = 1
//
// Example 2: Second occurrence of 'a'
//
// frequency['a'] = 1
//
// (1 ?? 0) + 1
// 1 + 1 = 2
//
// Result:
// frequency['a'] = 2
//
// ============================================================
// WHY USE A MAP?
// ============================================================
//
// Without a Map:
// You may need nested loops to count every character.
//
// With a Map:
// One traversal updates each character's frequency.
//
// A Map provides efficient average-case key lookup.
//
// ============================================================
// EDGE CASES
// ============================================================
//
// Input: "banana" -> {b: 1, a: 3, n: 2}
// Input: "hello"  -> {h: 1, e: 1, l: 2, o: 1}
// Input: "aaaa"   -> {a: 4}
// Input: ""       -> {}
//
// Word frequency:
// "Dart dart" -> {dart: 2}
//
// ============================================================
// KEY POINTS TO REMEMBER
// ============================================================
//
// 1. Map<K, V> stores key-value pairs.
// 2. The key is the character or word.
// 3. The value is its frequency.
// 4. ?? provides a default value when the lookup returns null.
// 5. (frequency[key] ?? 0) + 1 increments the count.
// 6. Character frequency: O(n) average time.
// 7. Word frequency: O(n) average time relative to input size.
// 8. Space complexity: O(k), where k is the number of distinct
//    characters or words.
//
// ============================================================
```
