// ===============================================================
// 🔹 Move Zeroes (Same Direction Two Pointer) — Easy
// ===============================================================
//
// Input  : [0, 1, 0, 3, 12]
// Output : [1, 3, 12, 0, 0]
//
// Input  : [0, 0, 1]
// Output : [1, 0, 0]
// ===============================================================

void main() {
  List<int> nums = [0, 1, 0, 3, 12];

  print("Input  : $nums");
  print("Output : ${moveZeros([...nums])}");
}

List<int> moveZeros(List<int> nums) {
  int write = 0;

  for (int read = 0; read < nums.length; read++) {
    if (nums[read] != 0) {
      nums[write] = nums[read];
      write++;
    }
  }

  while (write < nums.length) {
    nums[write] = 0;
    write++;
  }

  return nums;
}
