/*
53. Maximum Subarray
Solved
Medium
Topics
premium lock icon
Companies
Given an integer array nums, find the subarray with the largest sum, and return its sum.

 

Example 1:

Input: nums = [-2,1,-3,4,-1,2,1,-5,4]
Output: 6
Explanation: The subarray [4,-1,2,1] has the largest sum 6.
Example 2:

Input: nums = [1]
Output: 1
Explanation: The subarray [1] has the largest sum 1.
Example 3:

Input: nums = [5,4,-1,7,8]
Output: 23
Explanation: The subarray [5,4,-1,7,8] has the largest sum 23.
 

Constraints:

1 <= nums.length <= 105
-104 <= nums[i] <= 104
*/

void main() {
  var nums = [-2, 1, -3, 4, -1, 2, 1, -5, 4];
  var res = maxSubArrayBrute(nums);
  print(res);
  print("==");
  var res1 = maxSubArrayBruteToOptimal(nums);
  print(res1);
    print("==");
}

int maxSubArrayBrute(List<int> nums) {
  int maxSum = nums[0];

  for (int i = 0; i < nums.length; i++) {
    int sum = 0;

    for (int j = i; j < nums.length; j++) {
      sum += nums[j];

      maxSum = sum > maxSum ? sum : maxSum;
    }
  }

  return maxSum;
}

int maxSubArrayBruteToOptimal(List<int> nums) {
  int maxSum = nums[0];

  int currentSum = 0;
  for (var num in nums) {
    currentSum += num;

    maxSum = currentSum > maxSum ? currentSum : maxSum;
    if (currentSum < 0) {
      currentSum = 0;
    }
  }

  return maxSum;
}
