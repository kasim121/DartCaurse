// ===============================================================
// 🔹 3Sum (Two Pointer) — Medium
// ===============================================================
//
// Find all unique triplets that sum to 0.
// Fix one number, then Two Sum on the rest.
//
// Input  : [-1, 0, 1, 2, -1, -4]
// Output : [[-1, -1, 2], [-1, 0, 1]]
//
// Input  : [0, 1, 1]
// Output : []
// ===============================================================

void main() {
  List<int> nums = [-1, 0, 1, 2, -1, -4];

  var result = threeSum(nums);

  print("Input  : $nums");
  print("Output : $result");
}

List<List<int>> threeSum(List<int> nums) {
  nums.sort();
  List<List<int>> result = [];

  for (int i = 0; i < nums.length - 2; i++) {
    if (i > 0 && nums[i] == nums[i - 1]) {
      continue;
    }

    int left = i + 1;
    int right = nums.length - 1;

    while (left < right) {
      int sum = nums[i] + nums[left] + nums[right];

      if (sum == 0) {
        result.add([nums[i], nums[left], nums[right]]);
        left++;
        right--;

        while (left < right && nums[left] == nums[left - 1]) {
          left++;
        }
        while (left < right && nums[right] == nums[right + 1]) {
          right--;
        }
      } else if (sum < 0) {
        left++;
      } else {
        right--;
      }
    }
  }

  return result;
}
