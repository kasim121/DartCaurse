```dart
// ============================================================
// PROBLEM: Count Frequency of Each Element
// TOPIC: Array, Map, Hashing
// DIFFICULTY: Easy
//
// PLATFORM: GeeksforGeeks
//
// PROBLEM STATEMENT:
// Given a list of integers, count how many times each
// distinct element appears.
//
// INPUT:
// [1, 2, 3, 3, 2, 4, 4, 5, 5, 5, 5]
//
// OUTPUT:
// {1: 1, 2: 2, 3: 2, 4: 2, 5: 4}
//
// APPROACH: Map + if-else
//
// ============================================================

void main() {
  List<int> nums = [1, 2, 3, 3, 2, 4, 4, 5, 5, 5, 5];

  Map<int, int> result = countFreq(nums);

  print(result);
}

// ============================================================
// FUNCTION: Count Frequency
//
// KEY   = Number
// VALUE = Frequency of that number
//
// LOGIC:
// 1. Iterate through each number.
// 2. Check whether the number exists in the Map.
// 3. If it exists, increment its frequency.
// 4. Otherwise, initialize its frequency to 1.
//
// TIME COMPLEXITY: O(n) average
// SPACE COMPLEXITY: O(n)
// ============================================================

Map<int, int> countFreq(List<int> nums) {
  Map<int, int> map = {};

  for (var num in nums) {
    // Check whether the key already exists.
    if (map.containsKey(num)) {
      // Existing number: increment frequency.
      map[num] = map[num]! + 1;
    } else {
      // New number: initialize frequency to 1.
      map[num] = 1;
    }
  }

  return map;
}
```
