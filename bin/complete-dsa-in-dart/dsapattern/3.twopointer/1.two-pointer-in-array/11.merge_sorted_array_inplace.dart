void merge(List<int> nums1, int m, List<int> nums2, int n) {
  int i = m - 1;       // Pointer for last element in nums1's initial part
  int j = n - 1;       // Pointer for last element in nums2
  int k = m + n - 1;   // Pointer for the end position in nums1

  // Merge from the end of both arrays
  while (i >= 0 && j >= 0) {
    if (nums1[i] > nums2[j]) {
      nums1[k] = nums1[i];
      i--;
    } else {
      nums1[k] = nums2[j];
      j--;
    }
    k--;
  }

  // If any elements remain in nums2, copy them
  while (j >= 0) {
    nums1[k] = nums2[j];
    j--;
    k--;
  }
}

void main() {
  List<int> nums1 = [1, 2, 3, 0, 0, 0];
  int m = 3;
  List<int> nums2 = [2, 5, 6];
  int n = 3;

  merge(nums1, m, nums2, n);
  print(nums1); // Output: [1, 2, 2, 3, 5, 6]

  // Example 2
  nums1 = [1];
  m = 1;
  nums2 = [];
  n = 0;
  merge(nums1, m, nums2, n);
  print(nums1); // Output: [1]

  // Example 3
  nums1 = [0];
  m = 0;
  nums2 = [1];
  n = 1;
  merge(nums1, m, nums2, n);
  print(nums1); // Output: [1]
}
