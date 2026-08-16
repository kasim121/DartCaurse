// ===============================================================
// 🔹 Remove Duplicates II (Same Direction Two Pointer) — Medium
// ===============================================================
//
// Keep at most 2 copies of each value. In-place.
//
// Input  : [1, 1, 1, 2, 2, 3]
// Output : k = 5 , nums = [1, 1, 2, 2, 3]
//
// Input  : [0, 0, 1, 1, 1, 1, 2, 3, 3]
// Output : k = 7 , nums = [0, 0, 1, 1, 2, 3, 3]
// ===============================================================

void main() {
  List<int> nums = [1, 1, 1, 2, 2, 3];

  print("Input  : $nums");

  int k = removeDuplicates(nums);

  print("Output : k = $k , nums = ${nums.sublist(0, k)}");
}

int removeDuplicates(List<int> nums) {
  if (nums.length <= 2) {
    return nums.length;
  }

  int write = 2;

  for (int read = 2; read < nums.length; read++) {
    if (nums[read] != nums[write - 2]) {
      nums[write] = nums[read];
      write++;
    }
  }

  return write;
}
