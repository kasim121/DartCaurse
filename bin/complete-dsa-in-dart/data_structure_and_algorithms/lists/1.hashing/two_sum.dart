/*
==================================================
1. TWO SUM
LeetCode - Easy
==================================================

Problem:

Given an array of integers nums and an integer target,
return the indices of the two numbers such that they
add up to the target.

You may assume exactly one solution exists.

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

Time Complexity : O(n²)
Space Complexity: O(1)

--------------------------------------------------
*/

List<int> twoSumBrute(List<int> nums, int target) {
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
APPROACH 2: OPTIMAL
PATTERN: HASHING (HASH MAP)
==================================================

Definition:

Store previously seen numbers in a HashMap.

Map:

number -> index

For every number:

complement = target - currentNumber

If complement already exists,
return its index and current index.

Time Complexity : O(n)
Space Complexity: O(n)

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
MAIN
==================================================
*/

void main() {
  List<int> nums = [2, 7, 11, 15];
  int target = 9;

  print(twoSumBrute(nums, target));
  print(twoSumOptimal(nums, target));
}

/*
==================================================
DRY RUN
==================================================

nums = [2,7,11,15]
target = 9

i = 0

num = 2

complement = 7

map = {2 : 0}

-------------------------

i = 1

num = 7

complement = 2

2 already exists in map

Answer:

[0,1]

==================================================
INTERVIEW SUMMARY
==================================================

Approach              Pattern
--------------------------------------------------
Brute Force           Nested Loops
Optimal               Hashing (HashMap)

--------------------------------------------------
Primary Pattern

✓ Hashing

Folder

01.Hashing/
└── two_sum.dart

==================================================
*/