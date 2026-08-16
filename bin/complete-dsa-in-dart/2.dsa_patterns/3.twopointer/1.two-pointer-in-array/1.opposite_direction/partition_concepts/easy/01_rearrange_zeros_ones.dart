// ===============================================================
// 🔹 Rearrange 0s and 1s (Two Pointer) — Easy
// ===============================================================
//
// Input  : [0, 1, 0, 1, 1, 0]
// Output : [0, 0, 0, 1, 1, 1]
//
// Input  : [1, 1, 0, 0]
// Output : [0, 0, 1, 1]
// ===============================================================

void main() {
  List<int> nums = [0, 1, 0, 1, 1, 0];

  print("Input  : $nums");
  print("Output : ${rearrangeZerosAndOnes([...nums])}");
}

List<int> rearrangeZerosAndOnes(List<int> nums) {
  int left = 0;
  int right = nums.length - 1;

  while (left < right) {
    if (nums[left] == 0) {
      left++;
    } else if (nums[right] == 1) {
      right--;
    } else {
      int temp = nums[left];
      nums[left] = nums[right];
      nums[right] = temp;
      left++;
      right--;
    }
  }

  return nums;
}
