// ============================================================
// FILE: reverse_string_words_in_sentence.dart
// TOPIC: Strings, Loops, Two Pointers
// PROBLEM: Reverse the Order of Words in a Sentence
// ============================================================
//
// PROBLEM STATEMENT:
// Given a sentence, reverse the order of its words.
//
// Example:
// Input:  "I love Dart programming"
// Output: "programming Dart love I"
//
// Input:  "hello world"
// Output: "world hello"
//
// Input:  "a"
// Output: "a"
//
// Input:  ""
// Output: ""
//
// IMPORTANT DIFFERENCE:
//
// Reverse the string:
// "hello world" -> "dlrow olleh"
//
// Reverse the words:
// "hello world" -> "world hello"
//
// We reverse the ORDER OF WORDS,
// not the characters inside each word.
//
// ============================================================
// APPROACH 1: USING INBUILT reversed
// ============================================================
//
// LOGIC:
// 1. Split the sentence into a list of words.
// 2. Reverse the list using reversed.
// 3. Join the words using spaces.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
//
// ============================================================

String reverseWordsInbuilt(String sentence) {

  // Convert the sentence into a list of words.
  List<String> words = sentence.split(' ');

  // Reverse the order of words.
  List<String> reversedWords = words.reversed.toList();

  // Join the reversed words using spaces.
  return reversedWords.join(' ');
}

// ============================================================
// APPROACH 2: USING A LOOP
// ============================================================
//
// LOGIC:
// 1. Split the sentence into a list of words.
// 2. Create an empty result string.
// 3. Start from the last word.
// 4. Append each word to the result.
// 5. Return the reversed sentence.
//
// TIME COMPLEXITY: O(n²) in typical Dart implementations,
// because repeated string concatenation can copy characters.
//
// SPACE COMPLEXITY: O(n)
//
// ============================================================

String reverseWordsLoop(String sentence) {

  List<String> words = sentence.split(' ');

  String reversed = '';

  // Start from the last word.
  for (int i = words.length - 1; i >= 0; i--) {

    reversed += words[i];

    // Add a space between words.
    if (i > 0) {
      reversed += ' ';
    }
  }

  return reversed;
}

// ============================================================
// APPROACH 3: USING TWO POINTERS
// ============================================================
//
// LOGIC:
// 1. Split the sentence into a list of words.
// 2. Initialize left pointer at index 0.
// 3. Initialize right pointer at the last index.
// 4. Swap the words at both positions.
// 5. Move left forward and right backward.
// 6. Continue until both pointers meet or cross.
// 7. Join the words.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
//
// ============================================================

String reverseWordsTwoPointers(String sentence) {

  List<String> words = sentence.split(' ');

  int left = 0;
  int right = words.length - 1;

  while (left < right) {

    // Store the left word temporarily.
    String temp = words[left];

    // Move the right word to the left position.
    words[left] = words[right];

    // Move the original left word to the right position.
    words[right] = temp;

    // Move pointers toward the center.
    left++;
    right--;
  }

  return words.join(' ');
}

// ============================================================
// MAIN FUNCTION
// ============================================================

void main() {

  String sentence = "I love Dart programming";

  print("Original sentence: $sentence");

  print("Inbuilt approach: ${reverseWordsInbuilt(sentence)}");

  print("Loop approach: ${reverseWordsLoop(sentence)}");

  print("Two-pointer approach: ${reverseWordsTwoPointers(sentence)}");
}

// ============================================================
// COMPLETE TRACE: TWO-POINTER APPROACH
// ============================================================
//
// INPUT:
//
// sentence = "I love Dart programming"
//
// ------------------------------------------------------------
// STEP 1: SPLIT THE SENTENCE
//
// List<String> words = sentence.split(' ');
//
// Result:
//
// ["I", "love", "Dart", "programming"]
//
// Index:
//
//    0       1       2          3
//
// ------------------------------------------------------------
// STEP 2: INITIALIZATION
//
// left = 0
// right = words.length - 1
//
// right = 4 - 1
// right = 3
//
// Initial list:
//
// ["I", "love", "Dart", "programming"]
//
// ------------------------------------------------------------
// ITERATION 1:
//
// Condition:
//
// left < right
// 0 < 3 -> true
//
// Current values:
//
// words[left]  = "I"
// words[right] = "programming"
//
// SWAPPING:
//
// temp = "I"
//
// words[0] = "programming"
//
// words[3] = "I"
//
// List after swapping:
//
// ["programming", "love", "Dart", "I"]
//
// MOVE POINTERS:
//
// left++;
// right--;
//
// left = 1
// right = 2
//
// ------------------------------------------------------------
// ITERATION 2:
//
// Condition:
//
// left < right
// 1 < 2 -> true
//
// Current values:
//
// words[left]  = "love"
// words[right] = "Dart"
//
// SWAPPING:
//
// temp = "love"
//
// words[1] = "Dart"
//
// words[2] = "love"
//
// List after swapping:
//
// ["programming", "Dart", "love", "I"]
//
// MOVE POINTERS:
//
// left = 2
// right = 1
//
// ------------------------------------------------------------
// ITERATION 3:
//
// Condition:
//
// left < right
// 2 < 1 -> false
//
// Loop terminates.
//
// ------------------------------------------------------------
// STEP 3: JOIN THE WORDS
//
// words.join(' ');
//
// Result:
//
// "programming Dart love I"
//
// ------------------------------------------------------------
// FINAL OUTPUT:
//
// programming Dart love I
//
// ============================================================
// UNDERSTANDING IMPORTANT EXPRESSIONS
// ============================================================
//
// 1. sentence.split(' ')
//
// Splits a sentence wherever a space occurs.
//
// Example:
//
// "I love Dart".split(' ');
//
// Result:
//
// ["I", "love", "Dart"]
//
// ------------------------------------------------------------
//
// 2. words.length - 1
//
// Finds the last index of the list.
//
// Example:
//
// ["I", "love", "Dart"]
//
// Length = 3
// Last index = 3 - 1 = 2
//
// ------------------------------------------------------------
//
// 3. words.reversed
//
// Returns elements in reverse order as an Iterable.
//
// Example:
//
// ["I", "love", "Dart"].reversed
//
// Result:
//
// Dart, love, I
//
// ------------------------------------------------------------
//
// 4. toList()
//
// Converts an Iterable into a List.
//
// Example:
//
// words.reversed.toList()
//
// ------------------------------------------------------------
//
// 5. words.join(' ')
//
// Combines all words into a single string.
//
// Example:
//
// ["Dart", "love", "I"].join(' ')
//
// Result:
//
// "Dart love I"
//
// ------------------------------------------------------------
//
// 6. while (left < right)
//
// Continues swapping while the left pointer
// is before the right pointer.
//
// When left >= right, the loop terminates.
//
// ============================================================
// EDGE CASES
// ============================================================
//
// Input: "I love Dart"
// Output: "Dart love I"
//
// Input: "hello world"
// Output: "world hello"
//
// Input: "hello"
// Output: "hello"
//
// Input: "a b"
// Output: "b a"
//
// Input: ""
// Output: ""
//
// Input: "one two three"
// Output: "three two one"
//
// ============================================================
// KEY POINTS TO REMEMBER
// ============================================================
//
// 1. split() converts a sentence into a list of words.
// 2. reversed reverses the order of list elements.
// 3. toList() converts an Iterable into a List.
// 4. join(' ') combines words using spaces.
// 5. Two pointers start from opposite ends.
// 6. Swap the words, then move left++ and right--.
// 7. Stop when left >= right.
// 8. String is immutable in Dart.
// 9. Convert String into List<String> before swapping.
//
// ============================================================
// TIME AND SPACE COMPLEXITY
// ============================================================
//
// APPROACH 1: Inbuilt reversed
//
// Time Complexity:  O(n)
// Space Complexity: O(n)
//
// APPROACH 2: Loop
//
// Time Complexity:  O(n²) due to repeated concatenation
// Space Complexity: O(n)
//
// APPROACH 3: Two Pointers
//
// Time Complexity:  O(n)
// Space Complexity: O(n)
//
// n = length of the input sentence.
//
// ============================================================