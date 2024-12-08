void main() {
  // Test cases
  List<int> arr1 = [12, 35, 1, 10, 34, 1]; // Normal case
  print(secondLargest(arr1)); // Output: 34

  List<int> arr2 = [10, 10, 10]; // All elements are the same
  print(secondLargest(arr2)); // Output: -1

  List<int> arr3 = [5]; // Single element in the list
  print(secondLargest(arr3)); // Output: -1

  List<int> arr4 = [-1, -2, -3, -1]; // List with negative values
  print(secondLargest(arr4)); // Output: -2

  List<int> arr5 = [5, 7, 2, 9]; // Normal case
  print(secondLargest(arr5)); // Output: 7

  List<int> arr6 = [1, 2, 3, 4, 5]; // Elements in ascending order
  print(secondLargest(arr6)); // Output: 4

  List<int> arr7 = [5, 4, 3, 2, 1]; // Elements in descending order
  print(secondLargest(arr7)); // Output: 4

  List<int> arr8 = [10, 20, 20, 10]; // List with duplicate largest elements
  print(secondLargest(arr8)); // Output: 10
}

int secondLargest(List<int> arr) {
  // Edge case: If list has less than 2 elements, return -1
  if (arr.length < 2) {
    return -1;
  }

  int firstLargest = -double.infinity.toInt(); // Similar to Integer.MIN_VALUE
  int secondLargest = -double.infinity.toInt();

  for (int num in arr) {
    if (num > firstLargest) {
      secondLargest = firstLargest;
      firstLargest = num;
    } else if (num > secondLargest && num != firstLargest) {
      secondLargest = num;
    }
  }

  // If no valid second largest was found, return -1
  return (secondLargest == -double.infinity.toInt()) ? -1 : secondLargest;
}
