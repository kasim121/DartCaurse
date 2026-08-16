// ===============================================================
// 🔹 Remove Duplicates from Sorted Array (Two Pointer) — Easy
// ===============================================================
//
// Input  : [1, 1, 2]
// Output : k = 2 , nums = [1, 2]
//
// Input  : [0, 0, 1, 1, 1, 2, 2, 3, 4]
// Output : k = 5 , nums = [0, 1, 2, 3, 4]
// ===============================================================

void main() {
  List<int> nums = [0, 0, 1, 1, 1, 2, 2, 3, 4];

  print("Input  : $nums");

  int k = removeDuplicates(nums);

  print("Output : k = $k , nums = ${nums.sublist(0, k)}");
}

int removeDuplicates(List<int> nums) {
  if (nums.isEmpty) {
    return 0;
  }

  int write = 1;

  for (int read = 1; read < nums.length; read++) {
    if (nums[read] != nums[write - 1]) {
      nums[write] = nums[read];
      write++;
    }
  }

  return write;
}
