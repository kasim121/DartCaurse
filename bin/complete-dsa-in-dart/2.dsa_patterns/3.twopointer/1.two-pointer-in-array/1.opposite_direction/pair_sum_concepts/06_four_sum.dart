// ===============================================================
// 🔹 4Sum (Two Pointer) — Medium
// ===============================================================
//
// Find all unique quadruplets that sum to target.
// Fix two numbers, then Two Sum on the rest.
//
// Input  : [1, 0, -1, 0, -2, 2] , target = 0
// Output : [[-2, -1, 1, 2], [-2, 0, 0, 2], [-1, 0, 0, 1]]
//
// Input  : [2, 2, 2, 2, 2] , target = 8
// Output : [[2, 2, 2, 2]]
// ===============================================================

void main() {
  List<int> nums = [1, 0, -1, 0, -2, 2];
  int target = 0;

  var result = fourSum(nums, target);

  print("Input  : $nums");
  print("Target : $target");
  print("Output : $result");
}

List<List<int>> fourSum(List<int> nums, int target) {
  nums.sort();
  List<List<int>> result = [];
  int n = nums.length;

  for (int i = 0; i < n - 3; i++) {
    if (i > 0 && nums[i] == nums[i - 1]) {
      continue;
    }

    for (int j = i + 1; j < n - 2; j++) {
      if (j > i + 1 && nums[j] == nums[j - 1]) {
        continue;
      }

      int left = j + 1;
      int right = n - 1;

      while (left < right) {
        int sum = nums[i] + nums[j] + nums[left] + nums[right];

        if (sum == target) {
          result.add([nums[i], nums[j], nums[left], nums[right]]);
          left++;
          right--;

          while (left < right && nums[left] == nums[left - 1]) {
            left++;
          }
          while (left < right && nums[right] == nums[right + 1]) {
            right--;
          }
        } else if (sum < target) {
          left++;
        } else {
          right--;
        }
      }
    }
  }

  return result;
}
