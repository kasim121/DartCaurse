// File: secondmax.dart
//
// PROBLEM:
// Find the second maximum value in a list.
// Return null if it does not exist.

void main() {
  List<List<int>> tests = [
    [10, 20, 4, 45, 99],        // normal case
    [5, 5, 5],                  // all duplicates
    [2],                        // single element
    [],                         // empty list
    [1, 2, 3, 4, 5],            // sorted
    [9, 7, 5, 3, 1],            // reverse sorted
    [-10, -3, -20, -1],         // negative numbers
    [-5, 10, 3, -2, 8],         // mixed numbers
    [10, 10, 5, 5, 5],          // duplicates second max
    [10, 10, 9, 8],             // max repeated
    [10, 20],                   // two elements
    [5, 5],                     // two duplicates
    [1000000000, 999999999, 999999998], // large
  ];

  for (var list in tests) {
    print("List: $list");
    print("  Brute Force   → ${secondMaxBruteForce(list)}");
    print("  Optimized     → ${secondMaxOptimized(list)}");
    print("---------------------------------------");
  }
}

// --------------------------------------------------------------
// 1️⃣ BRUTE FORCE APPROACH
// Remove duplicates → sort → pick second last
// Time Complexity:    O(n log n)
// Space Complexity:   O(n) because of set/list copy
// --------------------------------------------------------------
int? secondMaxBruteForce(List<int> nums) {
  if (nums.length < 2) return null;

  List<int> unique = nums.toSet().toList();
  if (unique.length < 2) return null;

  unique.sort(); // ascending

  return unique[unique.length - 2]; // second last
}

// --------------------------------------------------------------
// 2️⃣ OPTIMIZED APPROACH (Single Pass)
// Time Complexity:    O(n)
// Space Complexity:   O(1)
// --------------------------------------------------------------
int? secondMaxOptimized(List<int> nums) {
  // nums = [5,1,4,2,3]
  if (nums.length < 2) return null;

  int? firstMax;   // null
  int? secondMax;  // null

  for (int num in nums) {

    // num = 5
    // firstMax == null → true
    // true || (not evaluated) → true
    if (firstMax == null || num > firstMax!) {
      secondMax = firstMax; // null
      firstMax = num;       // 5
    }
    // state: firstMax=5, secondMax=null

    // num = 1
    // firstMax == null → false
    // 1 > 5 → false
    // false || false → false
    else if (num != firstMax && (secondMax == null || num > secondMax!)) {
      secondMax = num; // 1
    }
    // state: firstMax=5, secondMax=1

    // num = 4
    // firstMax == null → false
    // 4 > 5 → false
    // false || false → false
    // else if:
    // 4 != 5 → true
    // 4 > 1 → true
    // executes
    // secondMax=4
    // state: firstMax=5, secondMax=4

    // num = 2
    // firstMax == null → false
    // 2 > 5 → false
    // false || false → false
    // else if:
    // 2 > 4 → false
    // no change

    // num = 3
    // firstMax == null → false
    // 3 > 5 → false
    // false || false → false
    // else if:
    // 3 > 4 → false
    // no change
  }

  return secondMax; // 4
}
