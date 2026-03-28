// Time complexity is determined by how the number of operations increases with the input size.
int sum(List<int> arr) {
  int total = 0;
  for (int i = 0; i < arr.length; i++) {
    total += arr[i]; // operation happens for each element
  }
  return total;
}

void main() {
  List<int> numbers = [1, 2, 3, 4, 5];
  print(sum(numbers)); // Output: 15
}
/*

Time Complexity Analysis:
Operations: The loop runs once for each element in the array, so if the array size is n, the number of operations is directly proportional to n.

Time Complexity: Since the loop runs n times, the time complexity is O(n).

Why: The number of steps increases linearly with the size of the input list. This is a linear relationship, so it is O(n).



Space Complexity Example  
Space complexity refers to the amount of memory an algorithm uses relative to the input size. 
We calculate this by considering the variables and data structures used by the algorithm.

*/