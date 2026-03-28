int countTripletsWithSmallerSum(List<int> arr, int targetSum) {
  arr.sort(); // Step 1: Sort the array
  int n = arr.length;
  int count = 0;

  // Step 2: Fix one element and use two pointers for the rest
  for (int i = 0; i < n - 2; i++) {
    int left = i + 1;
    int right = n - 1;

    while (left < right) {
      int currentSum = arr[i] + arr[left] + arr[right];

      // If sum is smaller than target, all triplets from left to right are valid
      if (currentSum < targetSum) {
        count += (right - left);
        left++;
      } else {
        right--;
      }
    }
  }

  return count;
}

void main() {
  List<int> arr1 = [-2, 0, 1, 3];
  int sum1 = 2;
  print(countTripletsWithSmallerSum(arr1, sum1)); // Output: 2

  List<int> arr2 = [5, 1, 3, 4, 7];
  int sum2 = 12;
  print(countTripletsWithSmallerSum(arr2, sum2)); // Output: 4
}
