/*
60/10
==================================================
268. MISSING NUMBER
LeetCode - Easy
==================================================

Problem:

Given an array nums containing n distinct numbers
in the range [0,n].

Return the missing number.

Example:

nums = [3,0,1]

Output:
2

==================================================
APPROACH 1: BRUTE FORCE
PATTERN: LINEAR SEARCH
==================================================

Definition:
For every number from 0 to n,
search the entire array.

Time Complexity : O(n²)
Space Complexity: O(1)

--------------------------------------------------
*/

int missingNumberBruteForce(List<int> nums) {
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
APPROACH 2: HASHSET
PATTERN: HASHING
==================================================

Definition:
Store all numbers in a HashSet.

Then find which number from 0..n
is missing.

Time Complexity : O(n)
Space Complexity: O(n)

--------------------------------------------------
*/

int missingNumberHashSet(List<int> nums) {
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
APPROACH 3: SORTING
PATTERN: SORTING
==================================================

Definition:
Sort the array.

Every value should equal its index.

Time Complexity : O(n log n)
Space Complexity: O(1)

--------------------------------------------------
*/

int missingNumberSorting(List<int> nums) {
  nums.sort();

  for (int i = 0; i < nums.length; i++) {
    if (nums[i] != i) {
      return i;
    }
  }

  return nums.length;
}

/*
==================================================
APPROACH 4: MATH FORMULA
PATTERN: MATHEMATICS
==================================================

Definition:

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

int missingNumberMath(List<int> nums) {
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
APPROACH 5: XOR
PATTERN: BIT MANIPULATION
==================================================

Property:

a ^ a = 0
a ^ 0 = a

All matching numbers cancel out.

Time Complexity : O(n)
Space Complexity: O(1)

--------------------------------------------------
*/

int missingNumberXOR(List<int> nums) {
  int xor = nums.length;

  for (int i = 0; i < nums.length; i++) {
    xor ^= i;
    xor ^= nums[i];
  }

  return xor;
}

/*
==================================================
APPROACH 6: OPTIMAL
PATTERN: INDEX MAPPING
==================================================

Observation:

Numbers belong to range [0,n]

Each value ideally belongs to:

value -> index

Example:

0 -> index 0
1 -> index 1
2 -> index 2

Use Cyclic Sort idea.

Time Complexity : O(n)
Space Complexity: O(1)

--------------------------------------------------
*/

int missingNumberOptimal(List<int> nums) {
  int i = 0;

  while (i < nums.length) {
    int current = nums[i];

    if (current < nums.length &&
        nums[i] != nums[current]) {
      int temp = nums[i];
      nums[i] = nums[current];
      nums[current] = temp;
    } else {
      i++;
    }
  }

  for (int index = 0; index < nums.length; index++) {
    if (nums[index] != index) {
      return index;
    }
  }

  return nums.length;
}

/*
==================================================
MAIN
==================================================
*/

void main() {
  List<int> nums = [3, 0, 1];

  print(missingNumberBruteForce(List.from(nums)));
  print(missingNumberHashSet(List.from(nums)));
  print(missingNumberSorting(List.from(nums)));
  print(missingNumberMath(List.from(nums)));
  print(missingNumberXOR(List.from(nums)));
  print(missingNumberOptimal(List.from(nums)));
}

/*
==================================================
DRY RUN (MATH)
==================================================

nums = [3,0,1]

n = 3

Expected Sum:

0+1+2+3 = 6

Actual Sum:

3+0+1 = 4

Missing:

6 - 4 = 2

==================================================
INTERVIEW SUMMARY
==================================================

Approach               Pattern
--------------------------------------------------
Brute Force            Linear Search
HashSet                Hashing
Sorting                Sorting
Math Formula           Mathematics
XOR                    Bit Manipulation
Optimal                Index Mapping

--------------------------------------------------
PRIMARY PATTERN

✓ Index Mapping

Other Important Patterns

✓ Math
✓ XOR
✓ Hashing

--------------------------------------------------
Folder

10.indexmapping/
└── missing_number.dart

==================================================
*/