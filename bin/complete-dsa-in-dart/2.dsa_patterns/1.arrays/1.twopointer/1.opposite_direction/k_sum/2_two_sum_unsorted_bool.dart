// ===============================================================
// 🔹 FILE 02 — 02_two_sum_unsorted_bool.dart
//     unsorted Two Sum  →  returns BOOL  (not numbers, not indices)
// ===============================================================
//
//   GFG: Two Sum - Pair with Given Sum
//
//   Array is NOT sorted.
//   Return true / false only.
//
// FIRST CHOICE  : HashSet     O(n) time, O(n) space
// NOT REQUIRED  : two pointer (we used it only because this folder
//                 is two pointer, and sorting is allowed)
//
// Why HashSet first:
//   n <= 10^5  →  need linear time
//   extra space is NOT banned
//   we do not need original indices, so Set is enough
//     (HashMap is for LeetCode 1 indices)
//
// Why two pointer is NOT required:
//   this question never asked for O(1) extra space
//   sorting costs extra O(n log n)
//   HashSet is faster and space of 10^5 still fits
//
// ===============================================================
//
// Statement (GFG):
//   Given an array arr[] of integers and another integer target.
//   Determine if there exist two distinct indices such that the
//   sum of their elements is equal to the target.
//
//   Input  : arr[] = [0, -1, 2, -3, 1] , target = -2
//   Output : true
//
//   Input  : arr[] = [1, -2, 1, 0, 5] , target = 0
//   Output : false
//
//   Input  : arr[] = [11] , target = 11
//   Output : false
//
// Constraints:
//   1 <= arr.size <= 10^5
//   -10^5 <= arr[i] <= 10^5
//   -2*10^5 <= target <= 2*10^5
//
// ===============================================================

void main() {
  List<List<dynamic>> tests = [
    [
      [0, -1, 2, -3, 1],
      -2,
    ],
    [
      [1, -2, 1, 0, 5],
      0,
    ],
    [
      [11],
      11,
    ],
  ];

  for (var test in tests) {
    List<int> arr = List<int>.from(test[0] as List);
    int target = test[1] as int;
    print("Input              : $arr , target = $target");
    print("Brute              : ${hasPairBruteForce(arr, target)}");
    print("HashSet (first)    : ${hasPairHashSet(arr, target)}");
    print("Two pointer (2nd)  : ${hasPairTwoPointer(arr, target)}\n");
  }
}

// ===============================================================
// BRUTE FORCE — return true / false
// Works on sorted OR unsorted.
// Time O(n²)   Space O(1)
// Interview: mention this first, then HashSet.
// n = 10^5 → this TLE, do not submit brute.
// ===============================================================
//
// TRACE  [0, -1, 2, -3, 1]  target = -2
//   i at -3, j at 1  →  -3 + 1 = -2  →  true
//
// TRACE  [11]  target = 11
//   no j after i  →  false
//
// ===============================================================

bool hasPairBruteForce(List<int> arr, int target) {
  for (int i = 0; i < arr.length; i++) {
    for (int j = i + 1; j < arr.length; j++) {
      if (arr[i] + arr[j] == target) {
        return true;
      }
    }
  }
  return false;
}

// ===============================================================
// FIRST CHOICE — Set based
// Time O(n)   Space O(n)
// ===============================================================
//
// Set stores only NUMBERS we have already seen.
// We do NOT store indices (this question is true/false).
//
// For each num:
//   complement = target - num
//   if complement is already in the set → a pair exists → true
//   else put num into the set and continue
//
// Check complement BEFORE adding num
// so we never pair a number with itself.
//
// TRACE  arr = [0, -1, 2, -3, 1]  target = -2
//
//   num =  0   complement = -2   set={}        -2 not in set  → add 0
//   num = -1   complement = -1   set={0}       -1 not in set  → add -1
//   num =  2   complement = -4   set={0,-1}    -4 not in set  → add 2
//   num = -3   complement =  1   set={0,-1,2}   1 not in set  → add -3
//   num =  1   complement = -3   set={0,-1,2,-3}
//                -3 IS in set  → true   (-3 + 1 = -2)
//
// TRACE  arr = [11]  target = 11
//   length < 2 → false  (cannot use the same element twice)
//
// Set vs HashMap:
//   Set     →  have I seen this number?     (this file)
//   HashMap →  number → index               (LeetCode 1)
//
// ===============================================================

bool hasPairHashSet(List<int> arr, int target) {
  if (arr.length < 2) {
    return false;
  }

  Set<int> seen = {};

  for (int num in arr) {
    int complement = target - num;

    if (seen.contains(complement)) {
      return true;
    }

    seen.add(num);
  }

  return false;
}

// ===============================================================
// NOT REQUIRED — sort + two pointer
// Kept only to compare. This problem does not need it.
// Time O(n log n)   Extra space O(n) for the copy
// ===============================================================

bool hasPairTwoPointer(List<int> arr, int target) {
  if (arr.length < 2) {
    return false;
  }

  List<int> nums = [...arr];
  nums.sort();

  int left = 0;
  int right = nums.length - 1;

  while (left < right) {
    int sum = nums[left] + nums[right];

    if (sum == target) {
      return true;
    } else if (sum < target) {
      left++;
    } else {
      right--;
    }
  }

  return false;
}

// ===============================================================
// TIME / SPACE
// ===============================================================
//
// Brute
//   nested loops O(n²)             →  TLE at n = 10^5
//   Space O(1)
//
// HashSet (use this)
//   loop n times, set lookup O(1)  →  Time  O(n)
//   set stores up to n numbers     →  Space O(n)
//   n = 10^5  →  1 lakh steps, ~few MB  →  allowed
//
// Two pointer (not required)
//   sort O(n log n) + scan O(n)    →  Time  O(n log n)
//   extra copy of array            →  Space O(n)
//   slower, not needed unless the
//   question bans extra space
//
// ===============================================================
