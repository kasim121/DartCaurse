// int? findMin(List<int> nums) {
//   if (nums.isEmpty) return null; // Handle edge case

//   int min = nums[0];
//   for (int i = 1; i < nums.length; i++) {
//     if (nums[i] < min) {
//       min = nums[i];
//     }
//   }
//   return min;
// }
int? minElement(List<int> nums) {
  if (nums.isEmpty) return null;
  int minElement = nums[0];
  for (int i = 1; i < nums.length; i++) {
    if (nums[i] < minElement) {
      minElement = nums[i];
    }
  }
  return minElement;
}

void main() {
  List<int> numbers = [2, 7, 1, 5, 9, 3];
  print('Minimum number: ${minElement(numbers)}'); // Output: Minimum number: 1
}
