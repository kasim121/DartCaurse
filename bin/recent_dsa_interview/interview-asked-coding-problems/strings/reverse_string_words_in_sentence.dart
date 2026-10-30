```dart
// ============================================================
// FILE: reverse_string_words_in_sentence.dart
// TOPIC: Strings, split(), reverse(), join()
// PROBLEM: Reverse the Order of Words in a Sentence
// ============================================================
//
// PROBLEM STATEMENT:
// Reverse the order of words in a sentence.
//
// Input:
// "I love Dart programming"
//
// Output:
// "programming Dart love I"
//
// IMPORTANT DIFFERENCE:
//
// Reverse the string:
// "hello world" -> "dlrow olleh"
//
// Reverse the words:
// "hello world" -> "world hello"
//
// In this problem, reverse the ORDER OF WORDS,
// not the characters inside each word.
//
// ============================================================
// APPROACH 1: USING split(), reversed, AND join()
// ============================================================
//
// LOGIC:
// 1. Split the sentence into words.
// 2. Reverse the list of words.
// 3. Join the words using spaces.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
//
// n = length of the input sentence.
//
// ============================================================

String reverseWords(String sentence) {
  // Convert the sentence into a list of words.
  List<String> words = sentence.split(' ');

  // Reverse the order of the words.
  List<String> reversedWords = words.reversed.toList();

  // Join the reversed words using spaces.
  return reversedWords.join(' ');
}

// ============================================================
// APPROACH 2: HANDLING EXTRA SPACES
// ============================================================
//
// PROBLEM:
// Input:
// "  I   love   Dart  "
//
// Using split(' ') directly can produce empty strings
// because multiple spaces exist between words.
//
// SOLUTION:
// Use trim() and split(RegExp(r'\s+')).
//
// trim():
// Removes leading and trailing whitespace.
//
// RegExp(r'\s+'):
// Matches one or more whitespace characters.
//
// ============================================================

String reverseWordsClean(String sentence) {
  // Remove whitespace from the beginning and end.
  String trimmedSentence = sentence.trim();

  // Return an empty string when there are no words.
  if (trimmedSentence.isEmpty) {
    return '';
  }

  // Split on one or more whitespace characters.
  List<String> words = trimmedSentence.split(RegExp(r'\s+'));

  // Reverse the order and join the words.
  return words.reversed.join(' ');
}

// ============================================================
// MAIN FUNCTION
// ============================================================

void main() {
  String sentence = "I love Dart programming";

  print("Original: $sentence");
  print("Reversed words: ${reverseWords(sentence)}");

  String sentenceWithSpaces = "  I   love   Dart  ";

  print("With extra spaces: ${reverseWordsClean(sentenceWithSpaces)}");

  print("Empty sentence: '${reverseWordsClean('   ')}'");
}

// ============================================================
// COMPLETE TRACE: reverseWords("I love Dart programming")
// ============================================================
//
// STEP 1: ORIGINAL SENTENCE
//
// sentence = "I love Dart programming"
//
// ------------------------------------------------------------
// STEP 2: SPLIT THE SENTENCE
//
// List<String> words = sentence.split(' ');
//
// Result:
// ["I", "love", "Dart", "programming"]
//
// Index:
//   0       1       2          3
//
// ------------------------------------------------------------
// STEP 3: REVERSE THE LIST
//
// words.reversed
//
// Result in reverse order:
// ["programming", "Dart", "love", "I"]
//
// NOTE:
// reversed returns an Iterable.
// toList() converts it into a List.
//
// ------------------------------------------------------------
// STEP 4: JOIN THE WORDS
//
// reversedWords.join(' ')
//
// Combines the words with one space between them.
//
// Result:
// "programming Dart love I"
//
// ------------------------------------------------------------
// FINAL OUTPUT:
//
// programming Dart love I
//
// ============================================================
// UNDERSTANDING IMPORTANT METHODS
// ============================================================
//
// 1. split(' ')
//
// Splits a string wherever a space occurs.
//
// Example:
// "I love Dart".split(' ')
//
// Result:
// ["I", "love", "Dart"]
//
// ------------------------------------------------------------
// 2. reversed
//
// Returns the elements in reverse order as an Iterable.
//
// Example:
// ["I", "love", "Dart"].reversed
//
// Iteration order:
// Dart, love, I
//
// ------------------------------------------------------------
// 3. toList()
//
// Converts an Iterable into a List.
//
// Example:
// words.reversed.toList()
//
// ------------------------------------------------------------
// 4. join(' ')
//
// Combines list elements into a string using a space
// between each element.
//
// Example:
// ["Dart", "love", "I"].join(' ')
//
// Result:
// "Dart love I"
//
// ------------------------------------------------------------
// 5. trim()
//
// Removes whitespace from the beginning and end.
//
// Example:
// "  hello  ".trim()
//
// Result:
// "hello"
//
// ------------------------------------------------------------
// 6. RegExp(r'\s+')
//
// \s matches whitespace.
// + means one or more occurrences.
//
// Therefore, RegExp(r'\s+') splits the sentence wherever
// one or more whitespace characters appear.
//
// ============================================================
// EDGE CASES
// ============================================================
//
// Input: "I love Dart"
// Output: "Dart love I"
//
// Input: "hello"
// Output: "hello"
//
// Input: "one two"
// Output: "two one"
//
// Input: "  hello   world  "
// Output from reverseWordsClean:
// "world hello"
//
// Input: ""
// Output from reverseWordsClean:
// ""
//
// Input: "    "
// Output from reverseWordsClean:
// ""
//
// ============================================================
// KEY POINTS TO REMEMBER
// ============================================================
//
// 1. split() converts a sentence into a list of words.
// 2. reversed reverses the order of list elements.
// 3. toList() converts an Iterable into a List.
// 4. join(' ') combines words with spaces.
// 5. trim() removes leading and trailing whitespace.
// 6. RegExp(r'\s+') handles repeated whitespace.
// 7. Use reverseWordsClean() when extra spaces are possible.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
//
// ============================================================
```
