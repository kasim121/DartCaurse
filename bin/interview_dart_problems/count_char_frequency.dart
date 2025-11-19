// File: char_frequency.dart
//
// PROBLEM:
// Count frequency of characters in a string.
// Example:
// Input:  "aabbcccde"
// Output: {a:2, b:2, c:3, d:1, e:1}

void main() {
  String str = "aabbcccde";

  print("Optimized Char Frequency: ${charFreqOptimized(str)}");
  print("Brute Force Char Frequency: ${charFreqBruteForce(str)}");
}

// --------------------------------------------------------------
// OPTIMIZED APPROACH (Single loop)
// Time Complexity: O(n)
// --------------------------------------------------------------
Map<String, int> charFreqOptimized(String s) {
  Map<String, int> freq = {};

  for (var ch in s.split("")) {
    freq[ch] = (freq[ch] ?? 0) + 1;
  }

  return freq;
}

// --------------------------------------------------------------
// BRUTE FORCE APPROACH (Nested loops)
// Time Complexity: O(n²)
// --------------------------------------------------------------
Map<String, int> charFreqBruteForce(String s) {
  Map<String, int> freq = {};

  for (int i = 0; i < s.length; i++) {
    int count = 0;

    for (int j = 0; j < s.length; j++) {
      if (s[i] == s[j]) {
        count++;
      }
    }

    freq[s[i]] = count;
  }

  return freq;
}
