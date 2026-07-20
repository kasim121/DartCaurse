/*
Basic String Manipulation Methods

toUpperCase() - Converts all characters to uppercase.
toLowerCase() - Converts all characters to lowercase.
trim() - Removes whitespace from both ends of a string.
leftTrim() - Removes whitespace from the start of a string.
rightTrim() - Removes whitespace from the end of a string.
split() - Splits a string into an array of substrings based on a delimiter.
substring(start, end) - Extracts characters from a string between specified indices.
replace(old, new) - Replaces occurrences of a specified substring with another substring.
replaceAll(pattern, replacement) - Replaces all occurrences of a pattern with a new substring (useful for patterns).
indexOf(substring) - Returns the index of the first occurrence of a substring.
lastIndexOf(substring) - Returns the index of the last occurrence of a substring.
contains(substring) - Checks if a string contains a specified substring.
charAt(index) - Accesses the character at a specific index in the string.
length - Retrieves the length of the string, useful for loops and boundary checks.
Pattern Matching (Regular Expressions) - Useful for complex pattern-based validation and extraction.
Algorithmic Concepts and Techniques
startsWith(prefix) - Checks if a string starts with a specific prefix.
endsWith(suffix) - Checks if a string ends with a specific suffix.

Reverse a String - Common in DSA for palindrome checking or backtracking problems.
Palindrome Check - Checks if a string reads the same forwards and backwards.
Find Substrings and Subsequences - Useful for searching and matching problems.
Anagram Detection - Checks if two strings are anagrams, usually by sorting or using hash maps.
Count Frequency of Characters - Often solved with hash maps to count occurrences of each character.

Additional Patterns and Use Cases
Sliding Window Technique - Commonly used with substring problems.
Two-Pointer Technique - Useful in string comparison and palindrome checks.
String Concatenation and Formatting - Combining strings for output or intermediate transformations.

Advanced Usage
Lexicographical Comparison - Used in sorting or ordering strings based on alphabetical order.
Custom Sorts with Comparator Functions - For specific ordering needs, useful for interview problem variations.
These methods, techniques, and algorithms will help you handle a wide variety of string-based DSA problems and build a strong foundation for solving complex challenges.

*/

void main() {
  String text = "  Dart Programming Language  ";

  // ==========================================================
  // Input:
  // "  Dart Programming Language  "
  // Output:
  // "  DART PROGRAMMING LANGUAGE  "
  // ==========================================================
  // 1. toUpperCase() - Converts all characters to uppercase
  String upperText = text.toUpperCase();
  print('Uppercase: $upperText');

  // ==========================================================
  // Input:
  // "  Dart Programming Language  "
  // Output:
  // "  dart programming language  "
  // ==========================================================
  // 2. toLowerCase() - Converts all characters to lowercase
  String lowerText = text.toLowerCase();
  print('Lowercase: $lowerText');

  // ==========================================================
  // Input:
  // "  Dart Programming Language  "
  // Output:
  // "Dart Programming Language"
  // ==========================================================
  // 3. trim() - Removes whitespace from both ends
  String trimmedText = text.trim();
  print('Trimmed: "$trimmedText"');

  // ==========================================================
  // Input:
  // "  Dart Programming Language  "
  // Output:
  // "Dart Programming Language  "
  // ==========================================================
  // 4. leftTrim() - Removes whitespace from the start
  String leftTrimmedText = text.replaceFirst(RegExp(r'^\s+'), '');
  print('Left Trimmed: "$leftTrimmedText"');

  // ==========================================================
  // Input:
  // "  Dart Programming Language  "
  // Output:
  // "  Dart Programming Language"
  // ==========================================================
  // 5. rightTrim() - Removes whitespace from the end
  String rightTrimmedText = text.replaceFirst(RegExp(r'\s+$'), '');
  print('Right Trimmed: "$rightTrimmedText"');

  // ==========================================================
  // Input:
  // "  Dart Programming Language  "
  // Delimiter:
  // " "
  // Output:
  // [, , Dart, Programming, Language, , ]
  // ==========================================================
  // 6. split() - Splits a string into a list
  List<String> words = text.split(' ');
  print('Split: $words');

  // ==========================================================
  // Input:
  // "  Dart Programming Language  "
  // Start Index: 2
  // End Index: 6
  // Output:
  // "Dart"
  // ==========================================================
  // 7. substring(start, end) - Extracts part of the string
  String substringText = text.substring(2, 6);
  print('Substring (2, 6): "$substringText"');

  // ==========================================================
  // Input:
  // "  Dart Programming Language  "
  // Replace:
  // Dart -> Flutter
  // Output:
  // "  Flutter Programming Language  "
  // ==========================================================
  // 8. replaceFirst() - Replaces first occurrence
  String replacedText = text.replaceFirst('Dart', 'Flutter');
  print('Replaced "Dart" with "Flutter": "$replacedText"');

  // ==========================================================
  // Input:
  // "  Dart Programming Language  "
  // Replace:
  // a -> @
  // Output:
  // "  D@rt Progr@mming L@ngu@ge  "
  // ==========================================================
  // 9. replaceAll() - Replaces all occurrences
  String replacedAllText = text.replaceAll('a', '@');
  print('Replaced all "a" with "@": "$replacedAllText"');

  // ==========================================================
  // Input:
  // "Programming"
  // Output:
  // 7
  // ==========================================================
  // 10. indexOf() - Finds first occurrence
  int index = text.indexOf('Programming');
  print('Index of "Programming": $index');

  // ==========================================================
  // Input:
  // "a"
  // Output:
  // 22
  // ==========================================================
  // 11. lastIndexOf() - Finds last occurrence
  int lastIndex = text.lastIndexOf('a');
  print('Last index of "a": $lastIndex');

  // ==========================================================
  // Input:
  // "Dart"
  // Output:
  // true
  // ==========================================================
  // 12. contains() - Checks substring exists
  bool containsDart = text.contains('Dart');
  print('Contains "Dart": $containsDart');

  // ==========================================================
  // Input:
  // Index: 3
  // Output:
  // "a"
  // ==========================================================
  // 13. [] (Character at index)
  String charAt = text[3];
  print('Character at index 3: "$charAt"');

  // ==========================================================
  // Input:
  // "  Dart Programming Language  "
  // Output:
  // 29
  // ==========================================================
  // 14. length - Returns total characters
  int length = text.length;
  print('Length of string: $length');

  // ==========================================================
  // Input:
  // "  Dart"
  // Output:
  // true
  // ==========================================================
  // 15. startsWith() - Checks starting text
  bool startsWithDart = text.startsWith('  Dart');
  print('Starts with "  Dart": $startsWithDart');

  // ==========================================================
  // Input:
  // "Language  "
  // Output:
  // true
  // ==========================================================
  // 16. endsWith() - Checks ending text
  bool endsWithLanguage = text.endsWith('Language  ');
  print('Ends with "Language  ": $endsWithLanguage');

  // ==========================================================
  // Input:
  // Pattern:
  // \bDart\b
  // Output:
  // true
  // ==========================================================
  // 17. RegExp - Pattern matching
  RegExp regExp = RegExp(r'\bDart\b');
  bool matches = regExp.hasMatch(text);
  print('Matches "Dart" in text: $matches');
}