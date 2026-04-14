/*
===============================
FREQUENCY COUNT (STRING & LIST)
===============================

Problem:
Count frequency of elements in:
1. String
2. List of numbers

Approach:
1. Brute Force → O(n²)
2. Optimal (HashMap) → O(n)
*/

void main() {
  // ✅ String
  print(bruteFreq("aba"));
  print(findFreq("aba"));

  // ✅ List
  print(findFreqNumBrute([1, 2, 2, 3, 3, 3, 4]));
  print(findFreqNum([1, 2, 2, 3, 3, 3, 4]));
}

//////////////////////////////////////////////////
// 🔴 BRUTE FORCE (O n²)
//////////////////////////////////////////////////

Map<String, int> bruteFreq(String str) {
  Map<String, int> map = {};
  var chars = str.split('');

  for (var i in chars) {
    int count = 0;

    for (var j in chars) {
      if (i == j) {
        count++;
      }
    }

    map[i] = count;
  }

  return map;
}

Map<int, int> findFreqNumBrute(List<int> list) {
  Map<int, int> map = {};

  for (var i in list) {
    int count = 0;

    for (var j in list) {
      if (i == j) {
        count++;
      }
    }

    map[i] = count;
  }

  return map;
}

//////////////////////////////////////////////////
// 🟢 OPTIMAL (HASHMAP) → O(n)
//////////////////////////////////////////////////

Map<String, int> findFreq(String s) {
  Map<String, int> map = {};

  for (var ch in s.split('')) {
    map[ch] = (map[ch] ?? 0) + 1;
  }

  return map;
}

Map<int, int> findFreqNum(List<int> list) {
  Map<int, int> map = {};

  for (var num in list) {
    map[num] = (map[num] ?? 0) + 1;
  }

  return map;
}