// ===============================================================
// 🔹 Squares of a Sorted Array (Two Pointer) — Easy
// ===============================================================
//
// Array is sorted (can have negatives).
// Fill result from the back with the larger square.
//
// Input  : [-4, -1, 0, 3, 10]
// Output : [0, 1, 9, 16, 100]
//
// Input  : [-7, -3, 2, 3, 11]
// Output : [4, 9, 9, 49, 121]
// ===============================================================

void main() {
  List<int> nums = [-4, -1, 0, 3, 10];

  var result = sortedSquares(nums);

  print("Input  : $nums");
  print("Output : $result");
}

List<int> sortedSquares(List<int> nums) {
  int left = 0;
  int right = nums.length - 1;
  List<int> result = List.filled(nums.length, 0);
  int write = nums.length - 1;

  while (left <= right) {
    int leftSq = nums[left] * nums[left];
    int rightSq = nums[right] * nums[right];

    if (leftSq > rightSq) {
      result[write] = leftSq;
      left++;
    } else {
      result[write] = rightSq;
      right--;
    }
    write--;
  }

  return result;
}
