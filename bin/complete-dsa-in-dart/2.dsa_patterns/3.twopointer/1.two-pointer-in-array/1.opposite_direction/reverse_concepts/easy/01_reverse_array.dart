// ===============================================================
// 🔹 Reverse Array (Two Pointer) — Easy
// ===============================================================
//
// Input  : [2, 7, 1, 5, 9, 3]
// Output : [3, 9, 5, 1, 7, 2]
//
// Input  : [1, 2, 3, 4]
// Output : [4, 3, 2, 1]
// ===============================================================

void main() {
  List<int> nums = [2, 7, 1, 5, 9, 3];

  print("Input  : $nums");
  print("Output : ${reverseArray([...nums])}");
}

List<int> reverseArray(List<int> nums) {
  int left = 0;
  int right = nums.length - 1;

  while (left < right) {
    int temp = nums[left];
    nums[left] = nums[right];
    nums[right] = temp;

    left++;
    right--;
  }

  return nums;
}
