// ============================================================
// FILE: two_sum.dart
// PROBLEM: Two Sum
// PLATFORM: LeetCode
// PROBLEM NUMBER: 1
// TOPIC: Array, HashMap
// DIFFICULTY: Easy
// ============================================================

// PROBLEM STATEMENT:
//
// Given an array of integers nums and an integer target,
// return the indices of the two numbers whose sum equals
// the target.
//
// RULES:
// 1. Each input has exactly one valid solution.
// 2. You cannot use the same element twice.
// 3. You can return the answer in any order.
//
// ------------------------------------------------------------
// INPUT:
//
// nums = [2, 7, 11, 15]
// target = 9
//
// OUTPUT:
//
// [0, 1]
//
// EXPLANATION:
//
// nums[0] = 2
// nums[1] = 7
//
// 2 + 7 = 9
//
// Therefore, the answer is [0, 1].
//
// ------------------------------------------------------------
// EXAMPLE 2:
//
// INPUT:
// nums = [3, 2, 4]
// target = 6
//
// OUTPUT:
// [1, 2]
//
// EXPLANATION:
// nums[1] = 2
// nums[2] = 4
//
// 2 + 4 = 6
//
// ------------------------------------------------------------
// EXAMPLE 3:
//
// INPUT:
// nums = [3, 3]
// target = 6
//
// OUTPUT:
// [0, 1]
//
// EXPLANATION:
// nums[0] = 3
// nums[1] = 3
//
// 3 + 3 = 6
//
// ============================================================
// APPROACH: HASHMAP
// ============================================================
//
// 1. Create a Map to store numbers and their indices.
// 2. Calculate the complement: target - current number.
// 3. Check whether the complement exists in the Map.
// 4. If it exists, return both indices.
// 5. Otherwise, store the current number and its index.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
//
// ============================================================

List<int> twoSum(List<int> nums, int target) {
  Map<int, int> seen = {};

  for (int i = 0; i < nums.length; i++) {
    int complement = target - nums[i];

    if (seen.containsKey(complement)) {
      return [seen[complement]!, i];
    }

    seen[nums[i]] = i;
  }

  return [];
}

// ============================================================
// MAIN FUNCTION
// ============================================================

void main() {
  List<int> nums = [2, 7, 11, 15];
  int target = 9;

  List<int> result = twoSum(nums, target);

  print('Input: nums = $nums, target = $target');
  print('Output: $result');
}

// ============================================================
// EXPECTED OUTPUT:
//
// Input: nums = [2, 7, 11, 15], target = 9
// Output: [0, 1]
// ============================================================
