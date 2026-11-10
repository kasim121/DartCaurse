// ===============================================================
// 🔹 Triplets with Smaller Sum (Two Pointer) — Medium
// ===============================================================
//
// Count triplets where nums[i] + nums[j] + nums[k] < target.
//
// Input  : [-2, 0, 1, 3] , target = 2
// Output : 2   ([-2, 0, 1], [-2, 0, 3])
//
// Input  : [5, 1, 3, 4, 7] , target = 12
// Output : 4
// ===============================================================

void main() {
  List<int> nums = [-2, 0, 1, 3];
  int target = 2;

  var result = tripletsWithSmallerSum(nums, target);

  print("Input  : $nums");
  print("Target : $target");
  print("Output : $result");
}

int tripletsWithSmallerSum(List<int> nums, int target) {
  nums.sort();
  int count = 0;

  for (int i = 0; i < nums.length - 2; i++) {
    int left = i + 1;
    int right = nums.length - 1;

    while (left < right) {
      int sum = nums[i] + nums[left] + nums[right];

      if (sum < target) {
        count += right - left;
        left++;
      } else {
        right--;
      }
    }
  }

  return count;
}
