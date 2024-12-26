void main() {
  // Test cases
  // List<int> nums1 = [12, 35, 1, 10, 34, 1]; // Normal case
  // print(secondLargest(nums1)); // Output: 34

  List<int> nums2 = [10, 10, 10]; // All elements are the same
  print(secondLargestFun(nums2)); // Output: -1

  // List<int> nums3 = [5]; // Single element in the list
  // print(secondLargest(nums3)); // Output: -1

  // List<int> nums4 = [-1, -2, -3, -1]; // List with negative values
  // print(secondLargest(nums4)); // Output: -2

  // List<int> nums5 = [5, 7, 2, 9]; // Normal case
  // print(secondLargest(nums5)); // Output: 7

  // List<int> nums6 = [1, 2, 3, 4, 5]; // Elements in ascending order
  // print(secondLargest(nums6)); // Output: 4

  // List<int> nums7 = [5, 4, 3, 2, 1]; // Elements in descending order
  // print(secondLargest(nums7)); // Output: 4

  // List<int> nums8 = [10, 20, 20, 10]; // List with duplicate largest elements
  // print(secondLargest(nums8)); // Output: 10
}

int secondLargestFun(List<int> nums) {
  if (nums.length < 2) {
    return -1;
  }
  int firstLargest = -double.infinity.toInt();
  int secondLargest = -double.infinity.toInt();
  for (var num in nums) {
    if (nums[num] > firstLargest) {
      secondLargest = firstLargest;
      firstLargest = nums[num];
    } else if (num > secondLargest && num != firstLargest) {
      secondLargest = num;
    }
  }
  return (secondLargest == -double.infinity.toInt()) ? -1 : secondLargest;
}

// int secondLargest(List<int> nums) {
//   // Edge case: If list has less than 2 elements, return -1
//   if (nums.length < 2) {
//     return -1;
//   }

//   int firstLargest = -double.infinity.toInt(); // Similar to Integer.MIN_VALUE
//   int secondLargest = -double.infinity.toInt();

//   for (int num in nums) {
//     if (num > firstLargest) {
//       secondLargest = firstLargest;
//       firstLargest = num;
//     } else if (num > secondLargest && num != firstLargest) {
//       secondLargest = num;
//     }
//   }

//   // If no valid second largest was found, return -1
//   return (secondLargest == -double.infinity.toInt()) ? -1 : secondLargest;
// }
