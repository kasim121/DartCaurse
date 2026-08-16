// ===============================================================
// 🔹 Merge Sorted Array In-Place (Two Pointer) — Medium
// ===============================================================
//
// nums1 has extra space at the end.
// Fill from the back so we do not overwrite unused values.
//
// Input  : nums1 = [1, 2, 3, 0, 0, 0] , m = 3
//          nums2 = [2, 5, 6]          , n = 3
// Output : [1, 2, 2, 3, 5, 6]
//
// Input  : nums1 = [1] , m = 1
//          nums2 = []  , n = 0
// Output : [1]
// ===============================================================

void main() {
  List<int> nums1 = [1, 2, 3, 0, 0, 0];
  List<int> nums2 = [2, 5, 6];

  print("Input  : nums1 = $nums1 , nums2 = $nums2");

  mergeInPlace(nums1, 3, nums2, 3);

  print("Output : $nums1");
}

void mergeInPlace(List<int> nums1, int m, List<int> nums2, int n) {
  int i = m - 1;
  int j = n - 1;
  int write = m + n - 1;

  while (i >= 0 && j >= 0) {
    if (nums1[i] > nums2[j]) {
      nums1[write] = nums1[i];
      i--;
    } else {
      nums1[write] = nums2[j];
      j--;
    }
    write--;
  }

  while (j >= 0) {
    nums1[write] = nums2[j];
    j--;
    write--;
  }
}
