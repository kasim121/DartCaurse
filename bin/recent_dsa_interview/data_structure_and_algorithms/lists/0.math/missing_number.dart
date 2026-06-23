/*
==================================================
268. MISSING NUMBER
LeetCode - Easy
==================================================

Problem:

Given an array nums containing n distinct numbers
in the range [0, n].

Return the missing number.

Example:

Input:
nums = [3,0,1]

Output:
2

==================================================
APPROACH 1: BRUTE FORCE
PATTERN: LINEAR SEARCH
==================================================

For every number from 0 to n,
search the entire array.

Time Complexity : O(n²)
Space Complexity: O(1)

--------------------------------------------------
*/

int missingNumberBrute(List<int> nums) {
  int n = nums.length;

  for (int candidate = 0; candidate <= n; candidate++) {
    bool found = false;

    for (int num in nums) {
      if (num == candidate) {
        found = true;
        break;
      }
    }

    if (!found) {
      return candidate;
    }
  }

  return -1;
}

/*
==================================================
APPROACH 2: BETTER
PATTERN: HASHING
==================================================

Store all numbers in a HashSet.

Check which number from 0 to n
is missing.

Time Complexity : O(n)
Space Complexity: O(n)

--------------------------------------------------
*/

int missingNumberBetter(List<int> nums) {
  Set<int> set = nums.toSet();

  for (int i = 0; i <= nums.length; i++) {
    if (!set.contains(i)) {
      return i;
    }
  }

  return -1;
}

/*
==================================================
APPROACH 3: OPTIMAL
PATTERN: MATHEMATICS
==================================================

Expected Sum:

0 + 1 + 2 + ... + n

Formula:

n * (n + 1) / 2

Missing Number:

expectedSum - actualSum

Time Complexity : O(n)
Space Complexity: O(1)

--------------------------------------------------
*/

int missingNumberOptimal(List<int> nums) {
  int n = nums.length;

  int expectedSum = n * (n + 1) ~/ 2;

  int actualSum = 0;

  for (int num in nums) {
    actualSum += num;
  }

  return expectedSum - actualSum;
}

/*
==================================================
MAIN
==================================================
*/

void main() {
  List<int> nums = [3, 0, 1];

  print("Brute Force : ${missingNumberBrute(List.from(nums))}");
  print("Better      : ${missingNumberBetter(List.from(nums))}");
  print("Optimal     : ${missingNumberOptimal(List.from(nums))}");
}

/*
==================================================
DRY RUN
==================================================

nums = [3,0,1]

n = 3

Expected Sum:

0 + 1 + 2 + 3 = 6

Actual Sum:

3 + 0 + 1 = 4

Missing Number:

6 - 4 = 2

==================================================
INTERVIEW SUMMARY
==================================================

Brute Force -> Linear Search
Better      -> Hashing
Optimal     -> Mathematics

Primary Pattern:

✓ Mathematics

Related Pattern:

✓ Hashing

Folder:

01.Arrays/
└── missing_number.dart

==================================================
*/
