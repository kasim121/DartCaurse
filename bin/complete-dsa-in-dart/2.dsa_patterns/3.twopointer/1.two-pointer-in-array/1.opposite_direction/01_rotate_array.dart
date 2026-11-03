// ===============================================================
// 🔹 Rotate Array (Two Pointer Reverse) — Medium
// ===============================================================
//
// Right rotate by k:
//   reverse whole array
//   reverse first k
//   reverse remaining
//
// Input  : [1, 2, 3, 4, 5] , k = 2
// Output : [4, 5, 1, 2, 3]
//
// Input  : [1, 2, 3, 4, 5, 6, 7] , k = 3
// Output : [5, 6, 7, 1, 2, 3, 4]
// ===============================================================

void main() {
  List<int> nums = [1, 2, 3, 4, 5];
  int k = 2;

  print("Input  : $nums");
  print("K      : $k");
  print("Output : ${rotateRight([...nums], k)}");
}

void reverseRange(List<int> nums, int left, int right) {
  while (left < right) {
    int temp = nums[left];
    nums[left] = nums[right];
    nums[right] = temp;
    left++;
    right--;
  }
}

List<int> rotateRight(List<int> nums, int k) {
  if (nums.isEmpty) {
    return nums;
  }

  k = k % nums.length;

  reverseRange(nums, 0, nums.length - 1);
  reverseRange(nums, 0, k - 1);
  reverseRange(nums, k, nums.length - 1);

  return nums;
}
