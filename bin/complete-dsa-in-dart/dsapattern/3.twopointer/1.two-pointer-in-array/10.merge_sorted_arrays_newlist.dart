List<int> mergeSortedArrays(List<int> nums1, List<int> nums2) {
  int i = 0;
  int j = 0;
  List<int> merged = [];

  // Merge both arrays while comparing elements
  while (i < nums1.length && j < nums2.length) {
    if (nums1[i] < nums2[j]) {
      merged.add(nums1[i]);
      i++;
    } else {
      merged.add(nums2[j]);
      j++;
    }
  }

  // Add remaining elements from nums1 (if any)
  while (i < nums1.length) {
    merged.add(nums1[i]);
    i++;
  }

  // Add remaining elements from nums2 (if any)
  while (j < nums2.length) {
    merged.add(nums2[j]);
    j++;
  }

  return merged;
}

void main() {
  List<int> nums1 = [1, 3, 5];
  List<int> nums2 = [2, 4, 6];

  List<int> result = mergeSortedArrays(nums1, nums2);
  print(result); // Output: [1, 2, 3, 4, 5, 6]
}
