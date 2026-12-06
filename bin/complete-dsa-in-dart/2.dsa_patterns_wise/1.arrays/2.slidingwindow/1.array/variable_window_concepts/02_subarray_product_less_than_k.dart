// ===============================================================
// 🔹 Subarray Product Less Than K (Variable Window) — Medium
// ===============================================================
//
// Count contiguous subarrays whose product is < k.
//
// Input  : [10, 5, 2, 6] , k = 100
// Output : 8
//
// Input  : [1, 2, 3] , k = 0
// Output : 0
// ===============================================================

void main() {
  List<int> nums = [10, 5, 2, 6];
  int k = 100;

  var result = numSubarrayProductLessThanK(nums, k);

  print("Input  : $nums");
  print("K      : $k");
  print("Output : $result");
}

int numSubarrayProductLessThanK(List<int> nums, int k) {
  if (k <= 1) {
    return 0;
  }

  int product = 1;
  int left = 0;
  int count = 0;

  for (int right = 0; right < nums.length; right++) {
    product *= nums[right];

    while (product >= k) {
      product ~/= nums[left];
      left++;
    }

    count += right - left + 1;
  }

  return count;
}
