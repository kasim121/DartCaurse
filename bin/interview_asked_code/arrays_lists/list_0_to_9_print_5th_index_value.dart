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
  // ---------------------------------------------------------
  // 1️⃣ Create list of 0 to 9
  // ---------------------------------------------------------
  List<int> numbers = List.generate(10, (index) => index);
  print("List: $numbers\n");

  // ---------------------------------------------------------
  // 2️⃣ Print value at index 5 (direct indexing)
  // ---------------------------------------------------------
  print("Value at index 5: ${numbers[5]}");

  // ---------------------------------------------------------
  // 3️⃣ Using elementAt()
  // ---------------------------------------------------------
  print("Using elementAt(5): ${numbers.elementAt(5)}");

  // ---------------------------------------------------------
  // 4️⃣ Store in variable then print
  // ---------------------------------------------------------
  int fifthValue = numbers[5];
  print("Stored value: $fifthValue");

  // ---------------------------------------------------------
  // 5️⃣ Safety check for out-of-range
  // ---------------------------------------------------------
  if (numbers.length > 5) {
    print("Safe Access: ${numbers[5]}");
  } else {
    print("Index 5 not available");
  }
}
