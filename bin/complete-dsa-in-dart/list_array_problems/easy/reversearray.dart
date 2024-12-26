// List<int> reverseIntArray(List<int> array) {
//   int left = 0;
//   int right = array.length - 1;

//   while (left < right) {
//     int temp = array[left];
//     array[left] = array[right];
//     array[right] = temp;

//     left++;
//     right--;
//   }

//   return array;
// }
List<int> reverseArray(List<int> nums) {
  int start = 0;
  int end = nums.length - 1;

  while (start < end) {
    int temp = nums[start];
    nums[start] = nums[end];
    nums[end] = temp;
    start++;
    end--;
  }
  return nums;
}

void main() {
  List<int> numbers = [2, 7, 1, 5, 9, 3];
  List<int> reversedNumbers = reverseArray(numbers);
  print(
      'Reversed array: $reversedNumbers'); // Output: Reversed array: [3, 9, 5, 1, 7, 2]
}
