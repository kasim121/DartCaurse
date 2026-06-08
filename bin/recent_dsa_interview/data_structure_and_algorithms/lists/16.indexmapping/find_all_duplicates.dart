/*

//60/5
Find All Duplicates in an Array
Solved
Medium
Topics
premium lock icon
Companies
Given an integer array nums of length n where all the integers of nums are in the range [1, n] and each integer appears at most twice, return an array of all the integers that appears twice.

You must write an algorithm that runs in O(n) time and uses only constant auxiliary space, excluding the space needed to store the output

 

Example 1:

Input: nums = [4,3,2,7,8,2,3,1]
Output: [2,3]
Example 2:

Input: nums = [1,1,2]
Output: [1]
Example 3:

Input: nums = [1]
Output: []
 

Constraints:

n == nums.length
1 <= n <= 105
1 <= nums[i] <= n
Each element in nums appears once or twice.
*/
/*
==================================================
FIND ALL DUPLICATES IN AN ARRAY
LeetCode 442 - Medium
==================================================

Problem:
Given an integer array nums of length n where all the
integers are in the range [1, n] and each integer appears
at most twice, return all integers that appear twice.

Example:
Input : [4,3,2,7,8,2,3,1]
Output: [2,3]

==================================================
APPROACH 1: BRUTE FORCE
PATTERN: NESTED LOOPS / EXHAUSTIVE SEARCH
==================================================

Definition:
Compare every element with every other element.

Intuition:
For each number, search the remaining array for
another occurrence.

Time Complexity : O(n²)
Space Complexity: O(1)

--------------------------------------------------
*/

List<int> findDuplicatesBruteForce(List<int> nums) {
  List<int> result = [];

  for (int i = 0; i < nums.length; i++) {
    for (int j = i + 1; j < nums.length; j++) {
      if (nums[i] == nums[j]) {
        result.add(nums[i]);
        break;
      }
    }
  }

  return result;
}

/*
==================================================
APPROACH 2: HASHSET
PATTERN: HASHING
==================================================

Definition:
Store visited elements in a HashSet.

Intuition:
If a number already exists in the set,
it is a duplicate.

Time Complexity : O(n)
Space Complexity: O(n)

--------------------------------------------------
*/

List<int> findDuplicatesHashSet(List<int> nums) {
  Set<int> seen = {};
  List<int> result = [];

  for (int num in nums) {
    if (seen.contains(num)) {
      result.add(num);
    } else {
      seen.add(num);
    }
  }

  return result;
}

/*
==================================================
APPROACH 3: FREQUENCY ARRAY
PATTERN: COUNTING
==================================================

Definition:
Store occurrence count of every number.

Observation:
Numbers are in range [1,n].

Time Complexity : O(n)
Space Complexity: O(n)

--------------------------------------------------
*/

List<int> findDuplicatesFrequency(List<int> nums) {
  List<int> freq = List.filled(nums.length + 1, 0);

  List<int> result = [];

  for (int num in nums) {
    freq[num]++;

    if (freq[num] == 2) {
      result.add(num);
    }
  }

  return result;
}

/*
==================================================
APPROACH 4: SORTING
PATTERN: SORTING
==================================================

Definition:
Sort the array and compare adjacent elements.

Intuition:
Duplicates become neighbors after sorting.

Time Complexity : O(n log n)
Space Complexity: Depends on sort implementation

--------------------------------------------------
*/

List<int> findDuplicatesSorting(List<int> nums) {
  nums.sort();

  List<int> result = [];

  for (int i = 1; i < nums.length; i++) {
    if (nums[i] == nums[i - 1]) {
      result.add(nums[i]);
    }
  }

  return result;
}

/*
==================================================
APPROACH 5: OPTIMAL
PATTERN: IN-PLACE HASHING / INDEX MAPPING
==================================================

Key Observation:

1 <= nums[i] <= n
n == nums.length

Every value has a valid index mapping.

value x -> index (x - 1)

Example:

value 4 -> index 3
value 2 -> index 1

Use the array itself as a HashMap.

Steps:
1. Find target index using value.
2. If already negative:
      duplicate found.
3. Otherwise:
      mark visited by making it negative.

Time Complexity : O(n)
Space Complexity: O(1)

This is the expected interview solution.

--------------------------------------------------
*/

List<int> findDuplicatesOptimal(List<int> nums) {
  List<int> result = [];

  for (int i = 0; i < nums.length; i++) {
    int index = nums[i].abs() - 1;

    if (nums[index] < 0) {
      result.add(index + 1);
    } else {
      nums[index] = -nums[index];
    }
  }

  return result;
}

/*
==================================================
MAIN
==================================================
*/

void main() {
  List<int> nums = [4, 3, 2, 7, 8, 2, 3, 1];

  print(findDuplicatesBruteForce(List.from(nums)));
  print(findDuplicatesHashSet(List.from(nums)));
  print(findDuplicatesFrequency(List.from(nums)));
  print(findDuplicatesSorting(List.from(nums)));
  print(findDuplicatesOptimal(List.from(nums)));
}

/*
==================================================
INTERVIEW SUMMARY
==================================================

Approach                 Pattern
--------------------------------------------------
Brute Force              Nested Loops
HashSet                  Hashing
Frequency Array          Counting
Sorting                  Sorting
Optimal                  Index Mapping /
                          In-Place Hashing

--------------------------------------------------
IMPORTANT RECOGNITION

Whenever you see:

1 <= nums[i] <= n
n == nums.length

Think:

✓ Index Mapping
✓ Cyclic Sort Family
✓ In-Place Hashing
✓ Missing/Duplicate Numbers Problems

Related Problems:

- Find the Duplicate Number
- Find All Duplicates in an Array
- Find Missing Number
- Find All Missing Numbers
- Set Mismatch
- First Missing Positive

==================================================
*/