// File: get_index_value_from_array.dart
//
// PROBLEM:
// Given an array (list) and an index, print the value at that index.
//
// Example:
// List:  [10, 20, 30, 40, 50]
// Index: 2
// Output: 30
//
// Also handle edge cases safely.

void main() {
  // ---------------------------------------------------------
  // 1️⃣ Create a sample array
  // ---------------------------------------------------------
  List<int> numbers = [10, 20, 30, 40, 50];
  int index = 2;

  print("List:  $numbers");
  print("Index: $index\n");

  // ---------------------------------------------------------
  // 2️⃣ Direct indexing
  // ---------------------------------------------------------
  print("Direct Access: ${numbers[index]}");

  // ---------------------------------------------------------
  // 3️⃣ Using elementAt()
  // ---------------------------------------------------------
  print("Using elementAt: ${numbers.elementAt(index)}");

  // ---------------------------------------------------------
  // 4️⃣ Store first then print
  // ---------------------------------------------------------
  int value = numbers[index];
  print("Stored Value: $value");

  // ---------------------------------------------------------
  // 5️⃣ Safe access with boundary check
  // ---------------------------------------------------------
  if (index >= 0 && index < numbers.length) {
    print("Safe Access: ${numbers[index]}");
  } else {
    print("Index out of range!");
  }

  // ---------------------------------------------------------
  // 6️⃣ Using try-catch (error-safe)
  // ---------------------------------------------------------
  try {
    print("Try-Catch Access: ${numbers[index]}");
  } catch (e) {
    print("Error: $e");
  }
}
