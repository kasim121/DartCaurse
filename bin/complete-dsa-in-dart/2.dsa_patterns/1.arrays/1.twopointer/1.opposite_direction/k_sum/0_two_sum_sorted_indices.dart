// ===============================================================
// 🔹 FILE 01 — 01_two_sum_sorted_indices.dart
//     sorted Two Sum  →  returns INDICES  (not numbers)
// ===============================================================
//
// Understand NUMBERS vs INDICES vs BOOL with one example:
//
//   arr (1-based) :  [  2,  7, 11, 15 ]
//   positions     :     1   2   3   4
//   target        :  9
//
//   NUMBERS  (values)     =  2 and 7     ← file 03
//   INDICES  (positions)  =  1 and 2     ← THIS FILE
//   BOOL     (exists?)    =  true        ← file 02
//
//   This file output : [1, 2]
//
// Same problem. Two platforms. Read statement 1, then statement 2.
//
// ===============================================================
// 1️⃣  GFG — Two Sum - Pair sum in sorted array | related to bool , it is is custom based on gfg bool two sum pair
// ===============================================================
//
// Statement:
//   Given a 1-based indexed integer array arr[] that is sorted
//   in non-decreasing order, along with an integer target.
//   Find two elements in the array such that their sum is equal
//   to target. If such a pair exists, return the indices of the
//   two elements in increasing order. If no such pair exists,
//   return [-1, -1].
//
//   Input  : arr[] = [2, 7, 11, 15] , target = 9
//   Output : 1 2
//   Explanation: arr[1] + arr[2] = 2 + 7 = 9
//
//   Input  : arr[] = [1, 3, 4, 6, 8, 11] , target = 10
//   Output : 3 4
//   Explanation: arr[3] + arr[4] = 4 + 6 = 10
//
// ===============================================================
// 2️⃣  LeetCode 167 — Two Sum II - Input Array Is Sorted
// ===============================================================
//
// Statement:
//   Given a 1-indexed array of integers numbers that is already
//   sorted in non-decreasing order, find two numbers such that
//   they add up to a specific target number. Let these two
//   numbers be numbers[index1] and numbers[index2] where
//   1 <= index1 < index2 <= numbers.length.
//
//   Return the indices of the two numbers, index1 and index2,
//   as an integer array [index1, index2] of length 2.
//
//   The tests are generated such that there is exactly one
//   solution. You may not use the same element twice.
//   Your solution must use only constant extra space.
//
//   Input  : numbers = [2, 7, 11, 15] , target = 9
//   Output : [1, 2]
//   Explanation: 2 + 7 = 9  →  index1 = 1, index2 = 2
//
//   Input  : numbers = [2, 3, 4] , target = 6
//   Output : [1, 3]
//   Explanation: 2 + 4 = 6  →  index1 = 1, index2 = 3
//
//   Input  : numbers = [-1, 0] , target = -1
//   Output : [1, 2]
//   Explanation: -1 + 0 = -1  →  index1 = 1, index2 = 2
//
// ===============================================================
// COMPARE  (same problem, tiny extra on GFG)
// ===============================================================
//
//   SAME
//     array already sorted
//     1-based indices
//     return [index1, index2]
//     cannot use the same element twice
//     two pointer from both ends
//
//   ONLY DIFFERENCE
//     GFG      : pair may not exist → return [-1, -1]
//     LeetCode : always exactly one solution
//
//   Same first example on both:
//     [2, 7, 11, 15] , target = 9  →  [1, 2]
//
// Related, but NOT this file:
//   FILE 02  02_two_sum_unsorted_bool.dart
//            unsorted, return BOOL  (true/false)
//   FILE 03  03_two_sum_unsorted_numbers.dart
//            unsorted, return the two NUMBERS  (not indices)
//   HashMap  6.hashmap/.../01_two_sum_unsorted_indices.dart
//            LeetCode 1 → original 0-based indices
//
//
// Array is already sorted → two pointer from both ends.
// Return 1-based indices  [left + 1, right + 1]
// left++ if sum is too small, right-- if sum is too large.
//
// ⚠️ Why we can return indices here:
//   Array is ALREADY sorted, so positions stay the real indices.
//
// ⚠️ If array is NOT sorted:
//   Two pointer still works AFTER sorting, but sorting changes positions.
//   Example:
//     unsorted  : [7, 11, 2, 15]  target = 9
//     after sort: [2, 7, 11, 15]
//     pair is still 2 + 7, but original indices are lost.
//
//   So:
//     - question asks for NUMBERS / true-false → sort + two pointer is OK
//     - question asks for original INDICES     → do NOT sort
//       (use HashMap, like LeetCode 1 Two Sum)
//
// ===============================================================

void main() {
  List<List<dynamic>> tests = [
    [
      [2, 7, 11, 15],
      9,
    ], // GFG + LC example
    [
      [1, 3, 4, 6, 8, 11],
      10,
    ], // GFG example
    [
      [2, 3, 4],
      6,
    ], // LC example
    [
      [-1, 0],
      -1,
    ], // LC example
    [
      [1, 2, 3],
      10,
    ], // no pair — only GFG needs this case
  ];

  for (var test in tests) {
    List<int> arr = List<int>.from(test[0] as List);
    int target = test[1] as int;

    print("Input           : $arr , target = $target");
    print("Brute (indices) : ${bruteForceIndices1Based(arr, target)}");
    print("GFG             : ${gfgPairSumSorted(arr, target)}");
    print("LeetCode 167    : ${leetCodeTwoSumII(arr, target)}\n");
  }
}

// ===============================================================
// BRUTE FORCE — return 1-based INDICES
// Works on sorted OR unsorted.
// Time O(n²)   Space O(1)
// Interview: mention this first, then use two pointer.
// ===============================================================
//
// i and j are two different positions (j = i + 1).
// If nums[i] + nums[j] == target → return [i+1, j+1]
//
// TRACE  [2, 7, 11, 15]  target = 9
//   i=0 (2), j=1 (7)  →  9  →  [1, 2]
//
// ===============================================================

List<int> bruteForceIndices1Based(List<int> arr, int target) {
  for (int i = 0; i < arr.length; i++) {
    for (int j = i + 1; j < arr.length; j++) {
      if (arr[i] + arr[j] == target) {
        return [i + 1, j + 1];
      }
    }
  }
  return [-1, -1];
}

// GFG: Two Sum - Pair sum in sorted array
// No pair → [-1, -1]
List<int> gfgPairSumSorted(List<int> arr, int target) {
  int left = 0;
  int right = arr.length - 1;

  while (left < right) {
    int sum = arr[left] + arr[right];

    if (sum == target) {
      return [left + 1, right + 1];
    } else if (sum < target) {
      left++;
    } else {
      right--;
    }
  }

  return [-1, -1];
}

// LeetCode 167: Two Sum II - Input Array Is Sorted
// Tests always have exactly one solution, so this never returns [-1, -1]
List<int> leetCodeTwoSumII(List<int> numbers, int target) {
  int left = 0;
  int right = numbers.length - 1;

  while (left < right) {
    int sum = numbers[left] + numbers[right];

    if (sum == target) {
      return [left + 1, right + 1];
    } else if (sum < target) {
      left++;
    } else {
      right--;
    }
  }

  return [-1, -1]; // unreachable on LeetCode tests
}
