/*
===============================
FREQUENCY COUNT (LIST)
===============================

Problem:
Count frequency of elements in:
2. List of numbers

Approach:
1. Brute Force → O(n²)
2. Optimal (HashMap) → O(n)
*/

void main() {
  // ✅ List
  print(findFreqNumBrute([1, 2, 2, 3, 3, 3, 4]));
  print(findFreqNum([1, 2, 2, 3, 3, 3, 4]));
}
//output: {1: 1, 2: 2, 3: 3, 4: 1}
//////////////////////////////////////////////////
// 🔴 BRUTE FORCE (O n²)
//////////////////////////////////////////////////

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

Map<int, int> findFreqNum(List<int> list) {
  Map<int, int> map = {};

  for (var num in list) {
    map[num] = (map[num] ?? 0) + 1;
  }

  return map;
}
 