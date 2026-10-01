/*

167. Two Sum II - Input Array Is Sorted
Solved
Medium
Topics
premium lock icon
Companies
Given a 1-indexed array of integers numbers that is already sorted in non-decreasing order, find two numbers such that they add up to a specific target number. Let these two numbers be numbers[index1] and numbers[index2] where 1 <= index1 < index2 <= numbers.length.

Return the indices of the two numbers index1 and index2, each incremented by one, as an integer array [index1, index2] of length 2.

The tests are generated such that there is exactly one solution. You may not use the same element twice.

Your solution must use only constant extra space.

 

Example 1:

Input: numbers = [2,7,11,15], target = 9
Output: [1,2]
Explanation: The sum of 2 and 7 is 9. Therefore, index1 = 1, index2 = 2. We return [1, 2].
Example 2:

Input: numbers = [2,3,4], target = 6
Output: [1,3]
Explanation: The sum of 2 and 4 is 6. Therefore index1 = 1, index2 = 3. We return [1, 3].
Example 3:

Input: numbers = [-1,0], target = -1
Output: [1,2]
Explanation: The sum of -1 and 0 is -1. Therefore index1 = 1, index2 = 2. We return [1, 2].
 

Constraints:

2 <= numbers.length <= 3 * 104
-1000 <= numbers[i] <= 1000
numbers is sorted in non-decreasing order.
-1000 <= target <= 1000
The tests are generated such that there is exactly one solution.

*/

class Solution {
  // =========================================================
  // 🟥 1. BRUTE FORCE
  // ---------------------------------------------------------
  // Time  : O(n²)
  // Space : O(1)
  // Check all pairs
  // =========================================================
  List<int> twoSumBruteForce(List<int> numbers, int target) {
    for (int i = 0; i < numbers.length; i++) {
      for (int j = i + 1; j < numbers.length; j++) {
        if (numbers[i] + numbers[j] == target) {
          return [i + 1, j + 1]; // convert to 1-based
        }
      }
    }
    return [];
  }

  // =========================================================
  // 🟨 2. HASHMAP (BETTER but NOT allowed here)
  // ---------------------------------------------------------
  // Time  : O(n)
  // Space : O(n) ❌ violates constraint
  // Works for unsorted arrays
  // =========================================================
/*

Memory Estimation (assuming 64-bit system)

1 int ≈ 8 bytes (Dart VM)
----------------------------------

n = 10
HashMap stores:
- n keys
- n values
≈ 20 integers

20 × 8 = 160 bytes

----------------------------------

n = 10^5

HashMap stores:
- 100,000 keys
- 100,000 values
= 200,000 integers

200,000 × 8 bytes
= 1,600,000 bytes
≈ 1.6 MB

----------------------------------

n = 10^9

HashMap stores:
- 1,000,000,000 keys
- 1,000,000,000 values
= 2,000,000,000 integers

2,000,000,000 × 8 bytes
= 16,000,000,000 bytes
≈ 16 GB

(Note: Real HashMap memory is even larger because
of buckets, hashing metadata, pointers, resizing, etc.)
*/

  List<int> twoSumHashMap(List<int> numbers, int target) {
    Map<int, int> map = {}; // value → index

    for (int i = 0; i < numbers.length; i++) {
      int complement = target - numbers[i];

      if (map.containsKey(complement)) {
        return [map[complement]! + 1, i + 1];
      }

      map[numbers[i]] = i;
    }
    return [];
  }

  // =========================================================
  // 🟩 3. TWO POINTER (OPTIMAL)
  // ---------------------------------------------------------
  // Time  : O(n)
  // Space : O(1) ✅
  // Uses sorted property
  // =========================================================
  List<int> twoSumTwoPointer(List<int> numbers, int target) {
    int left = 0;
    int right = numbers.length - 1;

    while (left < right) {
      int sum = numbers[left] + numbers[right];

      if (sum == target) {
        return [left + 1, right + 1]; // 1-based index
      } else if (sum < target) {
        left++; // need bigger sum
      } else {
        right--; // need smaller sum
      }
    }
    return [];
  }
}

// ===========================================================
// 🧪 TESTING (Matches LeetCode Examples)
// ===========================================================

void main() {
  Solution sol = Solution();

  // Example 1
  print(sol.twoSumTwoPointer([2, 7, 11, 15], 9)); // [1,2]

  // Example 2
  print(sol.twoSumTwoPointer([2, 3, 4], 6)); // [1,3]

  // Example 3
  print(sol.twoSumTwoPointer([-1, 0], -1)); // [1,2]

  // Compare all approaches
  print("\n--- Comparison ---");
  List<int> nums = [2, 7, 11, 15];
  int target = 9;

  print("Brute Force  : ${sol.twoSumBruteForce(nums, target)}");
  print("HashMap      : ${sol.twoSumHashMap(nums, target)}");
  print("Two Pointer  : ${sol.twoSumTwoPointer(nums, target)}");
}
