/*
60/9
88. Merge Sorted Array
Solved
Easy
Topics
premium lock icon
Companies
Hint
You are given two integer arrays nums1 and nums2, sorted in non-decreasing order, and two integers m and n, representing the number of elements in nums1 and nums2 respectively.

Merge nums1 and nums2 into a single array sorted in non-decreasing order.

The final sorted array should not be returned by the function, but instead be stored inside the array nums1. To accommodate this, nums1 has a length of m + n, where the first m elements denote the elements that should be merged, and the last n elements are set to 0 and should be ignored. nums2 has a length of n.

 

Example 1:

Input: nums1 = [1,2,3,0,0,0], m = 3, nums2 = [2,5,6], n = 3
Output: [1,2,2,3,5,6]
Explanation: The arrays we are merging are [1,2,3] and [2,5,6].
The result of the merge is [1,2,2,3,5,6] with the underlined elements coming from nums1.
Example 2:

Input: nums1 = [1], m = 1, nums2 = [], n = 0
Output: [1]
Explanation: The arrays we are merging are [1] and [].
The result of the merge is [1].
Example 3:

Input: nums1 = [0], m = 0, nums2 = [1], n = 1
Output: [1]
Explanation: The arrays we are merging are [] and [1].
The result of the merge is [1].
Note that because m = 0, there are no elements in nums1. The 0 is only there to ensure the merge result can fit in nums1.
 

Constraints:

nums1.length == m + n
nums2.length == n
0 <= m, n <= 200
1 <= m + n <= 200
-109 <= nums1[i], nums2[j] <= 109

*/

/*
==================================================
88. MERGE SORTED ARRAY
LeetCode - Easy
==================================================

Problem:
You are given two sorted arrays nums1 and nums2.

Merge nums2 into nums1 as one sorted array.

nums1 has extra space at the end to accommodate
all elements from nums2.

Example:

nums1 = [1,2,3,0,0,0]
m = 3

nums2 = [2,5,6]
n = 3

Output:
[1,2,2,3,5,6]

==================================================
APPROACH 1: BRUTE FORCE
PATTERN: MERGE ARRAYS
==================================================

Definition:
Create a new array and merge both arrays.

Steps:
1. Compare elements from both arrays.
2. Store smaller element in a new array.
3. Copy remaining elements.
4. Copy merged array back to nums1.

Time Complexity : O(m+n)
Space Complexity: O(m+n)

--------------------------------------------------
*/

void mergeBruteForce(
  List<int> nums1,
  int m,
  List<int> nums2,
  int n,
) {
  List<int> merged = [];

  int i = 0;
  int j = 0;

  while (i < m && j < n) {
    if (nums1[i] <= nums2[j]) {
      merged.add(nums1[i]);
      i++;
    } else {
      merged.add(nums2[j]);
      j++;
    }
  }

  while (i < m) {
    merged.add(nums1[i]);
    i++;
  }

  while (j < n) {
    merged.add(nums2[j]);
    j++;
  }

  for (int k = 0; k < merged.length; k++) {
    nums1[k] = merged[k];
  }
}

/*
==================================================
APPROACH 2: BETTER
PATTERN: SORTING
==================================================

Definition:
Copy nums2 into nums1 and sort.

Steps:
1. Fill empty positions of nums1 using nums2.
2. Sort nums1.

Time Complexity : O((m+n) log(m+n))
Space Complexity: O(1)

--------------------------------------------------
*/

void mergeSorting(
  List<int> nums1,
  int m,
  List<int> nums2,
  int n,
) {
  for (int i = 0; i < n; i++) {
    nums1[m + i] = nums2[i];
  }

  nums1.sort();
}

/*
==================================================
APPROACH 3: OPTIMAL
PATTERN: TWO POINTERS
==================================================

Definition:
Merge from the END of arrays.

Key Observation:

nums1 already has enough space.

Instead of shifting elements,
fill nums1 from the back.

Pointers:

i -> last valid element in nums1
j -> last element in nums2
k -> last position in nums1

Time Complexity : O(m+n)
Space Complexity: O(1)

Expected Interview Solution

--------------------------------------------------
*/

void mergeOptimal(
  List<int> nums1,
  int m,
  List<int> nums2,
  int n,
) {
  int i = m - 1;
  int j = n - 1;
  int k = m + n - 1;

  while (i >= 0 && j >= 0) {
    if (nums1[i] > nums2[j]) {
      nums1[k] = nums1[i];
      i--;
    } else {
      nums1[k] = nums2[j];
      j--;
    }

    k--;
  }

  while (j >= 0) {
    nums1[k] = nums2[j];
    j--;
    k--;
  }
}

/*
==================================================
DRY RUN
==================================================

nums1 = [1,2,3,0,0,0]
nums2 = [2,5,6]

i = 2 -> value 3
j = 2 -> value 6
k = 5

Compare 3 and 6

Place 6 at index 5

[1,2,3,0,0,6]

------------------

Compare 3 and 5

Place 5 at index 4

[1,2,3,0,5,6]

------------------

Compare 3 and 2

Place 3 at index 3

[1,2,3,3,5,6]

------------------

Compare 2 and 2

Place 2 at index 2

[1,2,2,3,5,6]

Done

==================================================
MAIN
==================================================
*/

void main() {
  List<int> nums1 = [1, 2, 3, 0, 0, 0];
  List<int> nums2 = [2, 5, 6];

  mergeOptimal(nums1, 3, nums2, 3);

  print(nums1);
}

/*
==================================================
INTERVIEW SUMMARY
==================================================

Approach               Pattern
--------------------------------------------------
Brute Force            Merge Arrays
Better                 Sorting
Optimal                Two Pointers

--------------------------------------------------
PRIMARY PATTERN

✓ Two Pointers

Folder:

2.twopointer/
└── merge_sorted_array.dart

--------------------------------------------------
RECOGNITION

Whenever you see:

✓ Two sorted arrays
✓ Need to merge
✓ Need O(1) extra space
✓ Compare elements from both ends

Think:

TWO POINTERS

--------------------------------------------------
SIMILAR PROBLEMS

✓ Merge Sorted Array
✓ Two Sum II
✓ Remove Duplicates from Sorted Array
✓ Move Zeroes
✓ Squares of a Sorted Array
✓ Container With Most Water

==================================================
*/