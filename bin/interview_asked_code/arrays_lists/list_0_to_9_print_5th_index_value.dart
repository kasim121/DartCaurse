// File: list_0_to_9_print_5th_index_value.dart
//
// PROBLEM:
// Create a list containing numbers from 0 to 9
// and print the value at index 5.
//
// Example:
// List: [0,1,2,3,4,5,6,7,8,9]
// Output: 5

void main() {
  List<int> numbers = List.generate(10, (index) => index);
  print("List: $numbers\n");

  print("Value at index 5: ${numbers[5]}");
}
