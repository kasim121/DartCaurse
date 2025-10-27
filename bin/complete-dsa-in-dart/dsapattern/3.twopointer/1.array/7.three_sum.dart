void main() {
  List<int> nums = [-1, 0, 1, 2, -1, -4];

  List<List<int>> result = threeSum(nums);

  print("Input: $nums");
  print("Triplets with sum 0: $result");
}

List<List<int>> threeSum(List<int> a) {
  a.sort(); // Step 1: Sort the array
  List<List<int>> result = [];

  // Step 2: Loop through the array
  for (int i = 0; i < a.length - 2; i++) {
    // Step 3: Skip duplicate elements for 'i'
    if (i > 0 && a[i] == a[i - 1]) continue;

    int left = i + 1;
    int right = a.length - 1;

    // Step 4: Use two-pointer approach
    while (left < right) {
      int sum = a[i] + a[left] + a[right];

      if (sum == 0) {
        result.add([a[i], a[left], a[right]]);

        // Step 5: Skip duplicates on left
        while (left < right && a[left] == a[left + 1]) {
          left++;
        }

        // Step 6: Skip duplicates on right
        while (left < right && a[right] == a[right - 1]) {
          right--;
        }

        left++;
        right--;
      } else if (sum < 0) {
        left++; // Increase sum
      } else {
        right--; // Decrease sum
      }
    }
  }

  return result;
}
