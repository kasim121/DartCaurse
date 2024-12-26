// int? findMax(List<int> nums) {
//   if (nums.isEmpty) return null; // Handle edge case

//   int max = nums[0];
//   for (int i = 1; i < nums.length; i++) {
//     if (nums[i] > max) {
//       max = nums[i];
//     }
//   }
//   return max;
// }
int? findMaxElement(List<int> nums) {
  if (nums.isEmpty) return null;
  int maxElement = nums[0];
  for (int i = 1; i < nums.length; i++) {
    if (nums[i] > maxElement) {
      maxElement = nums[i];
    }
  }
  return maxElement;
}

void main() {
  List<int> numbers = [2, 7, 1, 5, 9, 3];
  print(
      'Maximum number: ${findMaxElement(numbers)}'); // Output: Minimum number: 9
}
