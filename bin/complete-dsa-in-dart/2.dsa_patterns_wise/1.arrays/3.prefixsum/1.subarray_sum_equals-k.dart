/*
560. Subarray Sum Equals K
Solved
Medium
Topics
premium lock icon
Companies
Hint
Given an array of integers nums and an integer k, return the total number of subarrays whose sum equals to k.

A subarray is a contiguous non-empty sequence of elements within an array.

 

Example 1:

Input: nums = [1,1,1], k = 2
Output: 2
Example 2:

Input: nums = [1,2,3], k = 3
Output: 2
 

Constraints:

1 <= nums.length <= 2 * 104
-1000 <= nums[i] <= 1000
-107 <= k <= 107

*/
void main(){
  var nums = [1,1,1];
  int k = 2;
  var res = kSumBruteSolution(nums,k);
  print(res);
  print("======");
    var bruteToOptimal = kSumBruteToPrefixSumOtimization(nums,k);
  print(bruteToOptimal);

  print("======");
}

int kSumBruteSolution(List<int> nums, int k) {
  int count = 0;
  for(int i = 0; i < nums.length; i++){
    int sum = 0;
    for(int j  = i; j<nums.length; j++){
      sum+=nums[j];
      if(sum == k){
        count++;
      }
    }
  }
  return count;
}
int kSumBruteToPrefixSumOtimization(List<int> nums, int k) {
  Map<int,int> map = {};
  map[0] = 1;
  int count = 0;
  int prefixSum = 0;

  for(var num in nums){
    prefixSum+=num;
    if(map.containsKey(prefixSum-k)){
      count += map[prefixSum-k]!;

    }
   map[prefixSum] = (map[prefixSum]??0)+1;
  }
  return count;
}