// File: char_frequency_interview.dart

// PATTERN:
// 1. Brute Force (Nested Loop)
// 2. Hashing (Frequency Map) ⭐

// PROBLEM:
// Count frequency of characters in a string.
//
// Example:
// Input:  "aabbcccde"
// Output: {a:2, b:2, c:3, d:1, e:1}

void main() {
  String str = "aabbcccde";

  print("Input        : $str");
  print("Brute Force  : ${charFreqBruteForce(str)}");
  print("Optimized    : ${charFreqOptimized(str)}");
}

// ============================================================
// 🎯 INTERVIEW FLOW (WHAT TO SAY)
// ============================================================

// 1️⃣ Understanding:
// "We need to count occurrences of each character."

// 2️⃣ Brute Force:
// "Use nested loop → O(n²)"

// 3️⃣ Optimal ⭐:
// "Use HashMap to store frequency → O(n) time"


// ============================================================
// 1️⃣ BRUTE FORCE
// Pattern: Nested Loop
// Time: O(n²)
// ============================================================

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


// ============================================================
// 2️⃣ OPTIMAL ⭐
// Pattern: Hashing (Frequency Map)
// Time: O(n)
// Space: O(n)
// ============================================================

Map<String, int> charFreqOptimized(String s) {
  Map<String, int> freq = {};

  for (int i = 0; i < s.length; i++) {
    String ch = s[i];

    freq[ch] = (freq[ch] ?? 0) + 1; // freq[ch] ?? 0 means "if freq[ch] is null, use 0" => 0+1 becomes = 1
    //let say if ch = 'a' and freq['a'] is not null, then freq['a'] ?? 0 will evaluate to 1, and then we add 1 to it, resulting in freq['a'] being set to 2.
  }

  return freq;
}