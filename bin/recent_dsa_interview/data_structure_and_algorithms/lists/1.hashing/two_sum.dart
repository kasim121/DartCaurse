/*
60/8
==================================================
TWO SUM
LeetCode 1 - Easy
==================================================

Problem:
Given an array of integers nums and an integer target,
return indices of the two numbers such that they add
up to target.

Example:
nums = [2,7,11,15]
target = 9

Output:
[0,1]

==================================================
APPROACH 1: BRUTE FORCE
PATTERN: NESTED LOOPS
==================================================

Definition:
Check every possible pair.

Intuition:
For each element, try all remaining elements.

Time Complexity : O(n²)
Space Complexity: O(1)

--------------------------------------------------
*/

List<int> twoSumBruteForce(List<int> nums, int target) {
  for (int i = 0; i < nums.length; i++) {
    for (int j = i + 1; j < nums.length; j++) {
      if (nums[i] + nums[j] == target) {
        return [i, j];
      }
    }
  }

  return [];
}

/*
==================================================
APPROACH 2: SORTING + TWO POINTERS
PATTERN: TWO POINTERS
==================================================

Definition:
Sort the array and move two pointers toward
each other.

Intuition:
If sum is too small, move left pointer.
If sum is too large, move right pointer.

NOTE:
Since the problem asks for ORIGINAL INDICES,
we must store value-index pairs before sorting.

Time Complexity : O(n log n)
Space Complexity: O(n)

--------------------------------------------------
*/

List<int> twoSumTwoPointers(List<int> nums, int target) {
  List<List<int>> pairs = [];

  for (int i = 0; i < nums.length; i++) {
    pairs.add([nums[i], i]);
  }

  pairs.sort((a, b) => a[0].compareTo(b[0]));

  int left = 0;
  int right = pairs.length - 1;

  while (left < right) {
    int sum = pairs[left][0] + pairs[right][0];

    if (sum == target) {
      return [pairs[left][1], pairs[right][1]];
    } else if (sum < target) {
      left++;
    } else {
      right--;
    }
  }

  return [];
}

/*
==================================================
APPROACH 3: HASH MAP (OPTIMAL)
PATTERN: HASHING
==================================================

Definition:
Store previously seen numbers in a HashMap.

Map Structure:
number -> index

Intuition:
For every number, calculate the complement.

complement = target - currentNumber

If complement already exists in map,
we found the answer.

Time Complexity : O(n)
Space Complexity: O(n)

This is the expected interview solution.

--------------------------------------------------
*/

List<int> twoSumOptimal(List<int> nums, int target) {
  Map<int, int> map = {};

  for (int i = 0; i < nums.length; i++) {
    int complement = target - nums[i];

    if (map.containsKey(complement)) {
      return [map[complement]!, i];
    }

    map[nums[i]] = i;
  }

  return [];
}

/*
==================================================
DRY RUN
==================================================

nums   = [2,7,11,15]
target = 9

i = 0

num = 2
need = 7

map = {2:0}

-----------------

i = 1

num = 7
need = 2

2 already exists

Answer:
[0,1]

==================================================
MAIN
==================================================
*/

void main() {
  List<int> nums = [2, 7, 11, 15];
  int target = 9;

  print(twoSumBruteForce(nums, target));
  print(twoSumTwoPointers(nums, target));
  print(twoSumOptimal(nums, target));
}

/*
==================================================
INTERVIEW SUMMARY
==================================================

Approach                Pattern
--------------------------------------------------
Brute Force             Nested Loops
Two Pointers            Sorting + Two Pointers
Optimal                 Hashing

--------------------------------------------------
PATTERN CLASSIFICATION

Primary Pattern:
✓ Hashing

Alternative Pattern:
✓ Two Pointers (after sorting)

Folder:

1.hashing/
└── two_sum.dart

==================================================
*/