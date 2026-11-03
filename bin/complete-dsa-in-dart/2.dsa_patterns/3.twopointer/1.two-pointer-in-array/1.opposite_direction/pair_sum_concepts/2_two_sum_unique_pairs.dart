// ===============================================================
// 🔹 FILE 04 — 04_two_sum_unique_pairs.dart
//     unsorted Two Sum  →  ALL unique NUMBER pairs
// ===============================================================
//
//   GFG: 2 Sum – All distinct pairs with given sum
//
//   Not one pair. ALL pairs.
//   Duplicates skipped, so [1,3] is stored once even if
//   1 and 3 appear many times.
//
//   Input  : [1, 1, 1, 2, 2, 3, 3, 3] , target = 4
//   Pairs  : 1+3=4  and  2+2=4
//   Output : [[1, 3], [2, 2]]
//
//   We sort, then two pointer, then skip same values.
//   Sorting is OK because we return NUMBERS, not indices.
//
// Related:
//   FILE 03  one pair of numbers
//   FILE 02  true / false
//   FILE 01  1-based indices (already sorted)
//
// ===============================================================
//
// Statement:
//   Given an array arr[] and a target, find all distinct pairs
//   such that their sum equals target.
//   Pair (a, b) and (b, a) count as the same pair.
//   Do not repeat the same values.
//
//   Input  : arr[] = [1, 1, 1, 2, 2, 3, 3, 3] , target = 4
//   Output : [[1, 3], [2, 2]]
//
//   Input  : arr[] = [1, 5, 7, -1, 5] , target = 6
//   Output : [[-1, 7], [1, 5]]
//
//   Input  : arr[] = [1, 9, -1, 8, 6] , target = 4
//   Output : []
//
// ===============================================================
// WHY SKIP DUPLICATES
// ===============================================================
//
//   Without skip, [1,1,1,3,3,3] target 4 would add [1,3]
//   many times (each 1 with each 3).
//
//   After sort, same numbers sit together:
//     [1, 1, 1, 2, 2, 3, 3, 3]
//
//   When we take a pair, jump left past extra 1s
//   and jump right past extra 3s.
//
// ===============================================================

void main() {
  List<List<dynamic>> tests = [
    [
      [1, 1, 1, 2, 2, 3, 3, 3],
      4,
    ],
    [
      [1, 5, 7, -1, 5],
      6,
    ],
    [
      [1, 9, -1, 8, 6],
      4,
    ],
  ];

  for (var test in tests) {
    List<int> arr = List<int>.from(test[0] as List);
    int target = test[1] as int;
    print("Input  : $arr , target = $target");
    print("Brute           : ${bruteForceUniquePairs(arr, target)}");
    print("Two pointer     : ${uniquePairsWithSum(arr, target)}\n");
  }
}

// ===============================================================
// BRUTE FORCE — all unique NUMBER pairs
// Works on sorted OR unsorted.
// Time O(n²)   Space O(k)  k = number of unique pairs
// Interview: mention this first, then sort + two pointer.
// ===============================================================
//
// Nested loops try every (i, j), j = i+1.
// Store pair as smaller, larger so [1,3] and [3,1] are the same.
// A Set of keys keeps [1,3] only once.
//
// TRACE  [1, 1, 1, 2, 2, 3, 3, 3]  target = 4
//   many (1,3) pairs  →  keep [1, 3] once
//   (2,2) from two different 2s  →  keep [2, 2]
//
// ===============================================================

List<List<int>> bruteForceUniquePairs(List<int> arr, int target) {
  Set<String> seen = {};
  List<List<int>> result = [];

  for (int i = 0; i < arr.length; i++) {
    for (int j = i + 1; j < arr.length; j++) {
      if (arr[i] + arr[j] != target) {
        continue;
      }

      int a = arr[i];
      int b = arr[j];
      if (a > b) {
        int temp = a;
        a = b;
        b = temp;
      }

      String key = "$a,$b";
      if (seen.add(key)) {
        result.add([a, b]);
      }
    }
  }

  return result;
}

List<List<int>> uniquePairsWithSum(List<int> arr, int target) {
  if (arr.length < 2) {
    return [];
  }

  List<int> nums = [...arr];
  nums.sort();

  int left = 0;
  int right = nums.length - 1;
  List<List<int>> result = [];

  while (left < right) {
    int sum = nums[left] + nums[right];

    if (sum == target) {
      result.add([nums[left], nums[right]]);
      left++;
      right--;

      while (left < right && nums[left] == nums[left - 1]) {
        left++;
      }
      while (left < right && nums[right] == nums[right + 1]) {
        right--;
      }
    } else if (sum < target) {
      left++;
    } else {
      right--;
    }
  }

  return result;
}

// ===============================================================
// TIME / SPACE
// ===============================================================
//
// Brute
//   nested loops                    →  O(n²)
//   Set of pair keys                →  O(k)
//
// Two pointer (better)
//   sort                            →  O(n log n)
//   two pointer scan                →  O(n)
//   Time  : O(n log n)
//   Space : O(n)
//
// TRACE  [1, 1, 1, 2, 2, 3, 3, 3]  target = 4
//   after sort: same
//   left=1, right=3  →  4  →  add [1, 3], skip extra 1s and 3s
//   left=2, right=2  →  4  →  add [2, 2]
//   left >= right    →  stop
//   result: [[1, 3], [2, 2]]
//
// ===============================================================
