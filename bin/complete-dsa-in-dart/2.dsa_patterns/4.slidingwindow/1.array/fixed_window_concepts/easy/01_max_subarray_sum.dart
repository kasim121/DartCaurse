// ===============================================================
// 🔹 Max Subarray Sum of Size K (Fixed Window) — Easy
// ===============================================================
//
// Input  : [100, 200, 300, 400] , k = 2
// Output : 700   ([300, 400])
//
// Input  : [2, 1, 5, 1, 3, 2] , k = 3
// Output : 9     ([5, 1, 3])
// ===============================================================

void main() {
  List<int> nums = [100, 200, 300, 400];
  int k = 2;

  var result = maxSubarraySum(nums, k);

  print("Input  : $nums");
  print("K      : $k");
  print("Output : $result");
}

int maxSubarraySum(List<int> nums, int k) {
  int windowSum = 0;

  for (int i = 0; i < k; i++) {
    windowSum += nums[i];
  }

  int maxSum = windowSum;

  for (int i = k; i < nums.length; i++) {
    windowSum += nums[i] - nums[i - k];
    if (windowSum > maxSum) {
      maxSum = windowSum;
    }
  }

  return maxSum;
}
