// ===============================================================
// 🔹 Merge Two Sorted Arrays (Same Direction Two Pointer) — Easy
// ===============================================================
//
// Input  : nums1 = [1, 3, 5] , nums2 = [2, 4, 6]
// Output : [1, 2, 3, 4, 5, 6]
//
// Input  : nums1 = [1, 2] , nums2 = [3, 4, 5]
// Output : [1, 2, 3, 4, 5]
// ===============================================================

void main() {
  List<int> nums1 = [1, 3, 5];
  List<int> nums2 = [2, 4, 6];

  var result = mergeSortedArrays(nums1, nums2);

  print("Input  : nums1 = $nums1 , nums2 = $nums2");
  print("Output : $result");
}

List<int> mergeSortedArrays(List<int> nums1, List<int> nums2) {
  int i = 0;
  int j = 0;
  List<int> merged = [];

  while (i < nums1.length && j < nums2.length) {
    if (nums1[i] < nums2[j]) {
      merged.add(nums1[i]);
      i++;
    } else {
      merged.add(nums2[j]);
      j++;
    }
  }

  while (i < nums1.length) {
    merged.add(nums1[i]);
    i++;
  }

  while (j < nums2.length) {
    merged.add(nums2[j]);
    j++;
  }

  return merged;
}
