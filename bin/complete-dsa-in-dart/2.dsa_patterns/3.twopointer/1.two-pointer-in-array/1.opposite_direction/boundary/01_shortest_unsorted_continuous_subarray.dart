// ===============================================================
// 🔹 Shortest Unsorted Continuous Subarray (Two Pointer) — Medium
// ===============================================================
//
// Smallest window that, if sorted, makes the whole array sorted.
//
// Input  : [2, 6, 4, 8, 10, 9, 15]
// Output : 5   ([6, 4, 8, 10, 9])
//
// Input  : [1, 2, 3, 4]
// Output : 0
// ===============================================================

void main() {
  List<int> nums = [2, 6, 4, 8, 10, 9, 15];

  var result = findUnsortedSubarray(nums);

  print("Input  : $nums");
  print("Output : $result");
}

int findUnsortedSubarray(List<int> nums) {
  int n = nums.length;
  int left = 0;
  int right = n - 1;

  while (left < n - 1 && nums[left] <= nums[left + 1]) {
    left++;
  }

  if (left == n - 1) {
    return 0;
  }

  while (right > 0 && nums[right] >= nums[right - 1]) {
    right--;
  }

  int minVal = nums[left];
  int maxVal = nums[left];

  for (int i = left; i <= right; i++) {
    if (nums[i] < minVal) {
      minVal = nums[i];
    }
    if (nums[i] > maxVal) {
      maxVal = nums[i];
    }
  }

  while (left > 0 && nums[left - 1] > minVal) {
    left--;
  }

  while (right < n - 1 && nums[right + 1] < maxVal) {
    right++;
  }

  return right - left + 1;
}
