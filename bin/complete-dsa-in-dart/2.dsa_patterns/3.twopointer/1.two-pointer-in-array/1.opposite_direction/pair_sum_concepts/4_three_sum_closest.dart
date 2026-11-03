// ===============================================================
// 🔹 3Sum Closest (Two Pointer) — Medium
// ===============================================================
//
// Find the triplet whose sum is closest to target.
//
// Input  : [-1, 2, 1, -4] , target = 1
// Output : 2   (-1 + 2 + 1)
//
// Input  : [0, 0, 0] , target = 1
// Output : 0
// ===============================================================

void main() {
  List<int> nums = [-1, 2, 1, -4];
  int target = 1;

  var result = threeSumClosest(nums, target);

  print("Input  : $nums");
  print("Target : $target");
  print("Output : $result");
}

int threeSumClosest(List<int> nums, int target) {
  nums.sort();
  int closest = nums[0] + nums[1] + nums[2];

  for (int i = 0; i < nums.length - 2; i++) {
    int left = i + 1;
    int right = nums.length - 1;

    while (left < right) {
      int sum = nums[i] + nums[left] + nums[right];
      int sumDiff = sum - target;
      int closestDiff = closest - target;

      if (sumDiff.abs() < closestDiff.abs()) {
        closest = sum;
      }

      if (sum < target) {
        left++;
      } else if (sum > target) {
        right--;
      } else {
        return sum;
      }
    }
  }

  return closest;
}
