// ===============================================================
// 🔹 FILE 03 — 03_two_sum_unsorted_numbers.dart
//     unsorted Two Sum  →  returns NUMBERS  (not indices)
// ===============================================================
//
//   GFG: 2 Sum - Find a pair with given sum
//
//   Array is NOT sorted.
//   Return any one pair of NUMBERS. No pair → []
//
// FIRST CHOICE  : HashSet     O(n) time, O(n) space
// NOT REQUIRED  : sort + two pointer
//
// Why HashSet first (same reason as file 02):
//   we need VALUES, not original indices
//   extra space is not banned
//   O(n) is faster than sort O(n log n)
//
// Interview: only THIS extra case was required from the master list.
// Brute / index-mapping / sorted-return-numbers are NOT separate files.
//
// ===============================================================
//
// Statement (GFG):
//   Given an array of integers arr[] and an integer target,
//   find a pair of two numbers such that they add up to target.
//   You cannot use the same element twice.
//   If no such pair exists, return an empty array.
//
//   Input  : arr[] = [2, 9, 10, 4, 15] , target = 12
//   Output : [2, 10]
//
//   Input  : arr[] = [3, 2, 4] , target = 8
//   Output : []
//
//   Input  : arr[] = [7, 11, 2, 15] , target = 9
//   Output : [7, 2]   (or [2, 7])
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
    print("Input              : $arr , target = $target");
    print("Brute (numbers)    : ${bruteForceNumbers(arr, target)}");
    print("HashSet (first)    : ${findPairHashSet(arr, target)}");
    print("Two pointer (2nd)  : ${findPairTwoPointer(arr, target)}\n");
  }
}

// ===============================================================
// BRUTE FORCE — return NUMBERS
// Works on sorted OR unsorted.
// Time O(n²)   Space O(1)
// Interview: mention this first, then use HashSet.
// ===============================================================
//
// TRACE  [7, 11, 2, 15]  target = 9
//   7+11=18, 7+2=9  →  [7, 2]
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
// FIRST CHOICE — HashSet (return numbers)
// Time O(n)   Space O(n)
// ===============================================================
//
// Same as file 02 Set, but return [complement, num]
// instead of true.
//
// Check complement BEFORE adding, so we do not use
// the same element twice.
//
// TRACE  [7, 11, 2, 15]  target = 9
//   7  complement 2   set={}     2 not seen → add 7
//   11 complement -2  set={7}    not seen   → add 11
//   2  complement 7   set={7,11} 7 IS seen  → [7, 2]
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
// NOT REQUIRED — sort + two pointer
// Use only if extra space is banned.
// Time O(n log n)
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
