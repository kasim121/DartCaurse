// ===============================================================
// 🔹 Sort Colors / Dutch National Flag (Two Pointer) — Medium
// ===============================================================
//
// Sort 0s, 1s, 2s in-place using low, mid, high.
//
// Input  : [2, 0, 2, 1, 1, 0]
// Output : [0, 0, 1, 1, 2, 2]
//
// Input  : [2, 0, 1]
// Output : [0, 1, 2]
// ===============================================================

void main() {
  List<int> nums = [2, 0, 2, 1, 1, 0];

  print("Input  : $nums");
  print("Output : ${sortColors([...nums])}");
}

List<int> sortColors(List<int> nums) {
  int low = 0;
  int mid = 0;
  int high = nums.length - 1;

  while (mid <= high) {
    if (nums[mid] == 0) {
      int temp = nums[low];
      nums[low] = nums[mid];
      nums[mid] = temp;
      low++;
      mid++;
    } else if (nums[mid] == 1) {
      mid++;
    } else {  
      int temp = nums[mid];
      nums[mid] = nums[high];
      nums[high] = temp;
      high--;
    }
  }

  return nums;
}
