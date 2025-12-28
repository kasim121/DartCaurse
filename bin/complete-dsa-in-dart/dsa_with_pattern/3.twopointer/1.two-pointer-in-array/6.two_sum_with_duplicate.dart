void main() {
  List<int> a = [1, 1, 1, 2, 2, 3, 3, 3];
  int target = 4;

  List<List<int>> result = twoSumWithDuplicates(a, target);

  print("Input: $a");
  print("Target: $target");
  print("Unique Pairs: $result");
}

List<List<int>> twoSumWithDuplicates(List<int> a, int target) {
  a.sort(); // Sort the array first
  int left = 0;
  int right = a.length - 1;
  List<List<int>> result = [];

  // Step 1: Use two-pointer technique
  while (left < right) {
    int sum = a[left] + a[right];

    if (sum == target) {
      // Step 2: Store valid pair
      result.add([a[left], a[right]]);

      // Step 3: Move both pointers
      left++;
      right--;

      // Step 4: Skip duplicates safely on left
      while (left < right && a[left] == a[left - 1]) {
        left++;
      }

      // Step 5: Skip duplicates safely on right
      while (left < right && a[right] == a[right + 1]) {
        right--;
      }
    } else if (sum < target) {
      // Step 6: Need a bigger sum → move left
      left++;
    } else {
      // Step 7: Need a smaller sum → move right
      right--;
    }
  }

  return result;
}
