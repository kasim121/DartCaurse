
// ===============================================================
// FILE 03 — 03_two_sum_unsorted_numbers.dart
//
// PLATFORM  : GeeksforGeeks (GFG)
// PROBLEM   : 2 Sum - Find a pair with given sum | related to bool , it is is custome based on gfg bool two sum pair
//
// TOPIC     : Arrays, HashSet, Two Pointers
// DIFFICULTY: Easy
//
// ARRAY     : Unsorted
// RETURN    : Pair of NUMBERS (not indices)
//
// APPROACH ORDER:
// 1. Brute Force            O(n²)       O(1)
// 2. HashSet                O(n)        O(n)  ← RECOMMENDED
// 3. Sorting + Two Pointers O(n log n) O(n)
//
// ===============================================================
//
// PROBLEM STATEMENT:
// Given an array of integers arr[] and an integer target,
// find a pair of numbers whose sum equals the target.
//
// You cannot use the same element twice.
// If no such pair exists, return an empty array.
//
// EXAMPLES:
//
// Input  : arr = [2, 9, 10, 4, 15], target = 12
// Output : [2, 10]
//
// Input  : arr = [3, 2, 4], target = 8
// Output : []
//
// Input  : arr = [7, 11, 2, 15], target = 9
// Output : [7, 2] or [2, 7]
//
// ===============================================================

void main() {
  List<List<dynamic>> tests = [
    [
      [2, 9, 10, 4, 15],
      12,
    ],
    [
      [3, 2, 4],
      8,
    ],
    [
      [7, 11, 2, 15],
      9,
    ],
  ];

  for (var test in tests) {
    List<int> arr = List<int>.from(test[0] as List);
    int target = test[1] as int;

    print("Input              : $arr, target = $target");
    print("Brute Force        : ${bruteForceNumbers(arr, target)}");
    print("HashSet            : ${findPairHashSet(arr, target)}");
    print("Sorting + 2 Pointer: ${findPairTwoPointer(arr, target)}");
    print("");
  }
}

// ===============================================================
// 1. BRUTE FORCE — BASIC APPROACH
//
// TIME  : O(n²)
// SPACE : O(1)
//
// Check every possible pair.
// ===============================================================
//
// TRACE:
// arr = [7, 11, 2, 15], target = 9
//
// i = 0, arr[i] = 7
//   j = 1 → 7 + 11 = 18 → false
//   j = 2 → 7 + 2  = 9  → true
//   Return [7, 2]
//
// ===============================================================

List<int> bruteForceNumbers(List<int> arr, int target) {
  for (int i = 0; i < arr.length; i++) {
    for (int j = i + 1; j < arr.length; j++) {
      if (arr[i] + arr[j] == target) {
        return [arr[i], arr[j]];
      }
    }
  }

  return [];
}

// ===============================================================
// 2. HASHSET — RECOMMENDED APPROACH
//
// TIME  : O(n)
// SPACE : O(n)
//
// Check whether the complement was seen earlier.
// Check BEFORE adding the current number to avoid using
// the same array element twice.
//
// TRACE:
// arr = [7, 11, 2, 15], target = 9
//
// Iteration 1:
// num = 7
// complement = 9 - 7 = 2
// seen = {}
// 2 not found → add 7
// seen = {7}
//
// Iteration 2:
// num = 11
// complement = 9 - 11 = -2
// seen = {7}
// -2 not found → add 11
// seen = {7, 11}
//
// Iteration 3:
// num = 2
// complement = 9 - 2 = 7
// seen = {7, 11}
// 7 found → return [7, 2]
//
// Loop terminates immediately.
//
// ===============================================================

List<int> findPairHashSet(List<int> arr, int target) {
  if (arr.length < 2) {
    return [];
  }

  Set<int> seen = {};

  for (int num in arr) {
    int complement = target - num;

    if (seen.contains(complement)) {
      return [complement, num];
    }

    seen.add(num);
  }

  return [];
}

// ===============================================================
// 3. SORTING + TWO POINTERS — ALTERNATIVE
//
// TIME  : O(n log n)
// SPACE : O(n) for the copied list
//
// Sort the copy, then use left and right pointers.
//
// sum == target → pair found
// sum < target  → move left forward
// sum > target  → move right backward
//
// TRACE:
// arr = [7, 11, 2, 15], target = 9
//
// Sorted nums = [2, 7, 11, 15]
//
// Iteration 1:
// left = 0, right = 3
// sum = 2 + 15 = 17
// 17 > 9 → right--
//
// Iteration 2:
// left = 0, right = 2
// sum = 2 + 11 = 13
// 13 > 9 → right--
//
// Iteration 3:
// left = 0, right = 1
// sum = 2 + 7 = 9
// 9 == 9 → return [2, 7]
//
// ===============================================================

List<int> findPairTwoPointer(List<int> arr, int target) {
  if (arr.length < 2) {
    return [];
  }

  List<int> nums = [...arr];
  nums.sort();

  int left = 0;
  int right = nums.length - 1;

  while (left < right) {
    int sum = nums[left] + nums[right];

    if (sum == target) {
      return [nums[left], nums[right]];
    } else if (sum < target) {
      left++;
    } else {
      right--;
    }
  }

  return [];
}
