
// ============================================================
// PROBLEM: Count Frequency of Each Character in a String
// TOPIC: String, Map, Hashing
// DIFFICULTY: Easy
// PLATFORM: Common DSA Interview Problem
//
// PROBLEM STATEMENT:
// Given a string, count how many times each distinct character
// appears.
//
// INPUT:
// "abcabcabc"
//
// OUTPUT:
// {a: 3, b: 3, c: 3}
//
// APPROACH: Map + if-else
// ============================================================

void main() {
  String str = "abcabcabc";

  Map<String, int> result = countFreq(str);

  print(result);
  // Output: {a: 3, b: 3, c: 3}
}

// ============================================================
// FUNCTION: Count Character Frequency
//
// KEY   = Character
// VALUE = Frequency of that character
//
// LOGIC:
// 1. Iterate through each character in the string.
// 2. Check whether the character exists in the Map.
// 3. If it exists, increment its frequency.
// 4. Otherwise, initialize its frequency to 1.
//
// TIME COMPLEXITY: O(n) average
// SPACE COMPLEXITY: O(k)
//
// n = number of characters in the string
// k = number of distinct characters
// ============================================================

Map<String, int> countFreq(String str) {
  Map<String, int> map = {};

  for (int i = 0; i < str.length; i++) {
    String char = str[i];

    if (map.containsKey(char)) {
      // Existing character: increment frequency.
      map[char] = map[char]! + 1;
    } else {
      // New character: initialize frequency to 1.
      map[char] = 1;
    }
  }

  return map;
}

// ============================================================
// INTERVIEW NOTE:
//
// Alternative concise update:
// map[char] = (map[char] ?? 0) + 1;
//
// ?? returns 0 when map[char] is null.
//
// This is an alternative to the if-else approach.
// ============================================================
